//! Notebook document helpers: line navigation, todo checklists and simple
//! pipe tables stored as plain text (persisted unchanged in notes.toml).
//!
//! Document format (one block per line):
//!   - [ ] todo item        / - [x] done item
//!   | cell | cell |        contiguous lines form a table
//!   | --- | --- |          optional header separator row
//! Everything else remains a normal note/math line evaluated by the engine.
//!
//! All operations are bounded and no-panic: positions are clamped to the
//! buffer length and insertions fail cleanly when the buffer is full.

const std = @import("std");

pub const LineSpan = struct { start: usize, end: usize };

pub fn lineCount(text: []const u8) usize {
    var n: usize = 1;
    for (text) |ch| {
        if (ch == '\n') n += 1;
    }
    return n;
}

/// Start/end byte offsets of line `idx` within `text` (end excludes '\n').
pub fn lineBounds(text: []const u8, idx: usize) LineSpan {
    var cur: usize = 0;
    var start: usize = 0;
    var i: usize = 0;
    while (i <= text.len) : (i += 1) {
        if (i == text.len or text[i] == '\n') {
            if (cur == idx) return .{ .start = start, .end = i };
            if (i == text.len) break;
            cur += 1;
            start = i + 1;
        }
    }
    return .{ .start = text.len, .end = text.len };
}

/// Line index containing byte position `pos` (clamped).
pub fn lineIndexAt(text: []const u8, pos: usize) usize {
    const p = @min(pos, text.len);
    var n: usize = 0;
    for (text[0..p]) |ch| {
        if (ch == '\n') n += 1;
    }
    return n;
}

pub fn prevUtf8Boundary(text: []const u8, pos: usize) usize {
    if (pos == 0 or text.len == 0) return 0;
    var p = @min(pos, text.len) - 1;
    while (p > 0 and (text[p] & 0xC0) == 0x80) p -= 1;
    return p;
}

pub fn nextUtf8Boundary(text: []const u8, pos: usize) usize {
    if (pos >= text.len) return text.len;
    var p = pos + 1;
    while (p < text.len and (text[p] & 0xC0) == 0x80) p += 1;
    return p;
}

pub fn insertAt(buf: []u8, len: *usize, pos: usize, data: []const u8) bool {
    if (data.len == 0) return true;
    const p = @min(pos, len.*);
    if (len.* + data.len > buf.len) return false;
    var i = len.*;
    while (i > p) : (i -= 1) {
        buf[i + data.len - 1] = buf[i - 1];
    }
    @memcpy(buf[p .. p + data.len], data);
    len.* += data.len;
    return true;
}

pub fn deleteRange(buf: []u8, len: *usize, start_in: usize, end_in: usize) bool {
    const start = @min(start_in, len.*);
    const end = @min(@max(end_in, start), len.*);
    const count = end - start;
    if (count == 0) return true;
    var i = start;
    while (i + count < len.*) : (i += 1) {
        buf[i] = buf[i + count];
    }
    len.* -= count;
    return true;
}

// ── todos ────────────────────────────────────────────────────────────────

pub const TodoInfo = struct {
    done: bool,
    /// Byte offset of the state character inside `[ ]` relative to line start.
    state_pos: usize,
    /// Byte offset where the item text begins (after the marker/space).
    text_start: usize,
};

/// Parse a markdown-style todo line: `- [ ] item`, `* [x] item`, `[ ] item`
/// (leading spaces/tabs allowed).
pub fn parseTodo(line: []const u8) ?TodoInfo {
    var i: usize = 0;
    while (i < line.len and (line[i] == ' ' or line[i] == '\t')) i += 1;
    if (i + 1 < line.len and (line[i] == '-' or line[i] == '*' or line[i] == '+') and line[i + 1] == ' ') {
        i += 2;
    }
    if (i + 2 >= line.len) return null;
    if (line[i] != '[' or line[i + 2] != ']') return null;
    const st = line[i + 1];
    if (st != ' ' and st != 'x' and st != 'X') return null;
    const state_pos = i + 1;
    var ts = i + 3;
    if (ts < line.len and line[ts] == ' ') ts += 1;
    return .{ .done = st != ' ', .state_pos = state_pos, .text_start = ts };
}

pub fn toggleTodoLine(line: []u8) bool {
    const info = parseTodo(line) orelse return false;
    if (info.state_pos >= line.len) return false;
    line[info.state_pos] = if (info.done) ' ' else 'x';
    return true;
}

/// Toggle the todo marker on the line containing `pos`.
pub fn toggleTodoAt(buf: []u8, len: usize, pos: usize) bool {
    const text = buf[0..len];
    const li = lineIndexAt(text, pos);
    const span = lineBounds(text, li);
    return toggleTodoLine(buf[span.start..span.end]);
}

/// Insert a new todo line at/after the caret line and move caret into it.
pub fn insertTodo(buf: []u8, len: *usize, caret: *usize) bool {
    const text = buf[0..len.*];
    const cline = lineIndexAt(text, caret.*);
    var span = lineBounds(text, cline);
    if (tableBlockAt(text, cline)) |b| {
        span = lineBounds(text, b.last);
    }
    const line = text[span.start..span.end];
    if (std.mem.trim(u8, line, " \t").len == 0) {
        if (!insertAt(buf, len, span.start, "- [ ] ")) return false;
        caret.* = @min(len.*, span.start + 6);
        return true;
    }
    const ins = span.end;
    if (!insertAt(buf, len, ins, "\n- [ ] ")) return false;
    caret.* = @min(len.*, ins + 7);
    return true;
}

// ── tables ───────────────────────────────────────────────────────────────

pub const Cell = struct { start: usize, end: usize };

const CoreSpan = struct { start: usize, end: usize };

/// Leading/trailing-space-trimmed extent of a pipe-table line; null when the
/// line is not a table row.
fn tableCore(line: []const u8) ?CoreSpan {
    var a: usize = 0;
    var b: usize = line.len;
    while (a < b and (line[a] == ' ' or line[a] == '\t' or line[a] == '\r')) a += 1;
    while (b > a and (line[b - 1] == ' ' or line[b - 1] == '\t' or line[b - 1] == '\r')) b -= 1;
    if (b - a < 2) return null;
    if (line[a] != '|' or line[b - 1] != '|') return null;
    return .{ .start = a, .end = b };
}

pub fn isTableLine(line: []const u8) bool {
    return tableCore(line) != null;
}

pub fn isTableSeparator(line: []const u8) bool {
    const core = tableCore(line) orelse return false;
    var has_dash = false;
    for (line[core.start..core.end]) |ch| {
        if (ch == '-') {
            has_dash = true;
            continue;
        }
        if (ch == '|' or ch == ':' or ch == ' ' or ch == '\t') continue;
        return false;
    }
    return has_dash;
}

/// Split a table row into cells; offsets are trimmed content extents within
/// `line`. Empty cells produce start == end at the insertion point.
pub fn parseCells(line: []const u8, out: []Cell) usize {
    const core = tableCore(line) orelse return 0;
    var n: usize = 0;
    var seg_start = core.start + 1;
    var i = seg_start;
    while (i < core.end) : (i += 1) {
        if (line[i] == '|') {
            var a = seg_start;
            var b = i;
            while (a < b and (line[a] == ' ' or line[a] == '\t')) a += 1;
            while (b > a and (line[b - 1] == ' ' or line[b - 1] == '\t')) b -= 1;
            if (n < out.len) {
                out[n] = .{ .start = a, .end = b };
                n += 1;
            }
            seg_start = i + 1;
        }
    }
    return n;
}

pub fn cellCount(line: []const u8) usize {
    var tmp: [64]Cell = undefined;
    return parseCells(line, &tmp);
}

pub const Block = struct { first: usize, last: usize, cols: usize };

/// Contiguous table block containing `line_idx`, or null when that line is
/// not part of a table.
pub fn tableBlockAt(text: []const u8, line_idx: usize) ?Block {
    const cnt = lineCount(text);
    if (line_idx >= cnt) return null;
    const span = lineBounds(text, line_idx);
    if (!isTableLine(text[span.start..span.end])) return null;
    var first = line_idx;
    while (first > 0) {
        const p = lineBounds(text, first - 1);
        if (!isTableLine(text[p.start..p.end])) break;
        first -= 1;
    }
    var last = line_idx;
    while (last + 1 < cnt) {
        const n = lineBounds(text, last + 1);
        if (!isTableLine(text[n.start..n.end])) break;
        last += 1;
    }
    var cols: usize = 0;
    var c = first;
    while (c <= last and c < cnt) : (c += 1) {
        const s = lineBounds(text, c);
        const cc = cellCount(text[s.start..s.end]);
        if (cc > cols) cols = cc;
    }
    return .{ .first = first, .last = last, .cols = @max(cols, 1) };
}

pub const table_template =
    \\| Column 1 | Column 2 | Column 3 |
    \\| --- | --- | --- |
    \\|  |  |  |
    \\|  |  |  |
;
/// Caret offset inside `table_template` just after the first header label.
const template_first_cell_end: usize = 10;

pub fn insertTable(buf: []u8, len: *usize, caret: *usize) bool {
    const text = buf[0..len.*];
    const cline = lineIndexAt(text, caret.*);
    var span = lineBounds(text, cline);
    const in_table = tableBlockAt(text, cline) != null;
    if (in_table) span = lineBounds(text, tableBlockAt(text, cline).?.last);
    const line = text[span.start..span.end];
    const blank = std.mem.trim(u8, line, " \t").len == 0;
    const ins = if (blank) span.start else span.end;
    const prefix: []const u8 = if (blank) "" else if (in_table) "\n\n" else "\n";
    var tmp: [512]u8 = undefined;
    const payload = std.fmt.bufPrint(&tmp, "{s}{s}", .{ prefix, table_template }) catch return false;
    if (!insertAt(buf, len, ins, payload)) return false;
    caret.* = @min(len.*, ins + prefix.len + template_first_cell_end);
    return true;
}

pub fn tableAddRow(buf: []u8, len: *usize, caret: *usize) bool {
    const text = buf[0..len.*];
    const cline = lineIndexAt(text, caret.*);
    const b = tableBlockAt(text, cline) orelse return false;
    const last_span = lineBounds(text, b.last);
    var row: [256]u8 = undefined;
    var rn: usize = 0;
    row[rn] = '\n';
    rn += 1;
    var c: usize = 0;
    while (c < b.cols) : (c += 1) {
        if (rn + 4 > row.len) return false;
        row[rn] = '|';
        row[rn + 1] = ' ';
        row[rn + 2] = ' ';
        rn += 3;
    }
    if (rn + 1 > row.len) return false;
    row[rn] = '|';
    rn += 1;
    const ins = last_span.end;
    if (!insertAt(buf, len, ins, row[0..rn])) return false;
    caret.* = @min(len.*, ins + 4);
    return true;
}

pub fn tableAddCol(buf: []u8, len: *usize, caret: *usize) bool {
    const text = buf[0..len.*];
    const cline = lineIndexAt(text, caret.*);
    const b = tableBlockAt(text, cline) orelse return false;
    var c: usize = b.last + 1;
    while (c > b.first) {
        c -= 1;
        const span = lineBounds(buf[0..len.*], c);
        const line = buf[span.start..span.end];
        var core_end = span.end;
        while (core_end > span.start and (buf[core_end - 1] == ' ' or buf[core_end - 1] == '\t' or buf[core_end - 1] == '\r')) core_end -= 1;
        const sep = isTableSeparator(line);
        const ins_text: []const u8 = if (sep) " --- |" else "  |";
        const ins = core_end;
        const old_caret = caret.*;
        if (!insertAt(buf, len, ins, ins_text)) return false;
        if (old_caret >= ins) caret.* = @min(len.*, old_caret + ins_text.len);
    }
    return true;
}

pub fn tableDeleteRow(buf: []u8, len: *usize, caret: *usize) bool {
    const text = buf[0..len.*];
    const cline = lineIndexAt(text, caret.*);
    const b = tableBlockAt(text, cline) orelse return false;
    const span = lineBounds(text, cline);
    if (isTableSeparator(text[span.start..span.end])) return false;
    var data_rows: usize = 0;
    var i = b.first;
    while (i <= b.last and i < lineCount(text)) : (i += 1) {
        const s = lineBounds(text, i);
        if (!isTableSeparator(text[s.start..s.end])) data_rows += 1;
    }
    if (data_rows <= 1) {
        const first_span = lineBounds(text, b.first);
        const last_span = lineBounds(text, b.last);
        var del_start = first_span.start;
        var del_end = last_span.end;
        if (del_end < len.* and buf[del_end] == '\n') {
            del_end += 1;
        } else if (del_start > 0 and buf[del_start - 1] == '\n') {
            del_start -= 1;
        }
        _ = deleteRange(buf, len, del_start, del_end);
        caret.* = @min(caret.*, len.*);
        return true;
    }
    var del_start = span.start;
    var del_end = span.end;
    if (del_end < len.* and buf[del_end] == '\n') {
        del_end += 1;
    } else if (del_start > 0 and buf[del_start - 1] == '\n') {
        del_start -= 1;
    }
    _ = deleteRange(buf, len, del_start, del_end);
    caret.* = @min(caret.*, len.*);
    if (caret.* >= del_start and caret.* < del_end + 1) caret.* = @min(del_start, len.*);
    return true;
}

/// Count todo lines and completed ones for the notebook header.
pub fn todoProgress(text: []const u8) struct { done: usize, total: usize } {
    var done: usize = 0;
    var total: usize = 0;
    var it = std.mem.splitScalar(u8, text, '\n');
    while (it.next()) |line| {
        if (parseTodo(line)) |info| {
            total += 1;
            if (info.done) done += 1;
        }
    }
    return .{ .done = done, .total = total };
}

// ── tests ────────────────────────────────────────────────────────────────

test "notes: line navigation and utf8 boundaries" {
    const t = std.testing;
    const s = "alpha\nbeta\n\ngamma";
    try t.expectEqual(@as(usize, 4), lineCount(s));
    const l1 = lineBounds(s, 1);
    try t.expectEqualStrings("beta", s[l1.start..l1.end]);
    const l2 = lineBounds(s, 2);
    try t.expectEqual(@as(usize, 0), l2.end - l2.start);
    try t.expectEqual(@as(usize, 0), lineIndexAt(s, 0));
    try t.expectEqual(@as(usize, 1), lineIndexAt(s, 6));
    try t.expectEqual(@as(usize, 3), lineIndexAt(s, s.len));
    const u = "a\u{00E9}b";
    try t.expectEqual(@as(usize, 1), prevUtf8Boundary(u, 3));
    try t.expectEqual(@as(usize, 3), nextUtf8Boundary(u, 1));
}

test "notes: todo parsing and toggling" {
    const t = std.testing;
    const a = parseTodo("- [ ] buy milk").?;
    try t.expect(!a.done);
    try t.expectEqual(@as(usize, 3), a.state_pos);
    try t.expectEqual(@as(usize, 6), a.text_start);
    const b = parseTodo("  * [X] done").?;
    try t.expect(b.done);
    try t.expect(parseTodo("hello") == null);
    try t.expect(parseTodo("- [y] nope") == null);
    var buf: [64]u8 = undefined;
    const src = "- [ ] task";
    @memcpy(buf[0..src.len], src);
    var len: usize = src.len;
    try t.expect(toggleTodoAt(&buf, len, 8));
    try t.expectEqualStrings("- [x] task", buf[0..len]);
    try t.expect(toggleTodoAt(&buf, len, 0));
    try t.expectEqualStrings("- [ ] task", buf[0..len]);
    // Insert a todo after a regular line.
    var caret: usize = len;
    try t.expect(insertTodo(&buf, &len, &caret));
    try t.expectEqualStrings("- [ ] task\n- [ ] ", buf[0..len]);
    _ = &len;
}

test "notes: table cells, block, row/column edits" {
    const t = std.testing;
    const row = "| a | bb |  |";
    var cells: [8]Cell = undefined;
    const n = parseCells(row, &cells);
    try t.expectEqual(@as(usize, 3), n);
    try t.expectEqualStrings("a", row[cells[0].start..cells[0].end]);
    try t.expectEqualStrings("bb", row[cells[1].start..cells[1].end]);
    try t.expectEqual(@as(usize, 0), cells[2].end - cells[2].start);
    try t.expect(isTableLine(row));
    try t.expect(isTableSeparator("| --- | :---: |"));
    try t.expect(!isTableSeparator(row));

    var buf: [1024]u8 = undefined;
    const src =
        \\| A | B |
        \\| --- | --- |
        \\| 1 | 2 |
    ;
    @memcpy(buf[0..src.len], src);
    var len: usize = src.len;
    const block = tableBlockAt(buf[0..len], 2).?;
    try t.expectEqual(@as(usize, 2), block.cols);
    try t.expectEqual(@as(usize, 0), block.first);
    try t.expectEqual(@as(usize, 2), block.last);

    var caret: usize = len;
    try t.expect(tableAddRow(&buf, &len, &caret));
    try t.expect(std.mem.endsWith(u8, buf[0..len], "\n|  |  |"));
    caret = lineBounds(buf[0..len], 1).start; // separator-ish line
    try t.expect(!tableDeleteRow(&buf, &len, &caret));

    var b2: [1024]u8 = undefined;
    const s2 =
        \\| A | B |
        \\| 1 | 2 |
    ;
    @memcpy(b2[0..s2.len], s2);
    var l2: usize = s2.len;
    var c2: usize = 4;
    try t.expect(tableAddCol(&b2, &l2, &c2));
    try t.expectEqualStrings("| A | B |  |\n| 1 | 2 |  |", b2[0..l2]);

    c2 = 4;
    try t.expect(tableDeleteRow(&b2, &l2, &c2));
    try t.expectEqualStrings("| A | B |  |", b2[0..l2]);
}

test "notes: table template and progress" {
    const t = std.testing;
    var buf: [2048]u8 = undefined;
    var len: usize = 0;
    var caret: usize = 0;
    try t.expect(insertTable(&buf, &len, &caret));
    try t.expect(std.mem.startsWith(u8, buf[0..len], "| Column 1 | Column 2 | Column 3 |\n| --- | --- | --- |"));
    const doc = "- [x] done\n- [ ] open\ntext";
    const p = todoProgress(doc);
    try t.expectEqual(@as(usize, 1), p.done);
    try t.expectEqual(@as(usize, 2), p.total);
}
