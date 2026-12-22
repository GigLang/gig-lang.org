const std = @import("std");
const List = std.ArrayList(u8);
const alloc = std.heap.page_allocator;

fn first(n: u8) !u8 {
    var list: List = .empty;
    // Clean up on success and on error.
    defer list.deinit(alloc);
    try list.append(alloc, n);
    return list.items[0];
}

fn grow() !u8 {
    var list: List = .empty;
    defer list.deinit(alloc);
    try list.append(alloc, 7);

    const view = list.items;
    const saved = view[0]; // Copy now.
    try list.append(alloc, 42);
    // Read through the new view.
    return saved + list.items[1];
}

fn score(src: []const u8) !usize {
    const copy = try alloc.dupe(u8, src);
    defer alloc.free(copy);

    // Count nonzero pixels.
    var count: usize = 0;
    for (copy) |px| {
        if (px != 0) count += 1;
    }
    return count;
}

fn preview(row: []const u8) void {
    std.debug.assert(row[0] == 7);
}

fn previewThenGrow() !usize {
    var list: List = .empty;
    defer list.deinit(alloc);
    try list.append(alloc, 7);

    const t = try std.Thread.spawn(
        .{}, preview, .{list.items},
    );
    t.join(); // Read before resizing.
    try list.append(alloc, 42);
    return list.items.len;
}

fn submit(reject: bool) !void {
    const row = [_]u8{ 7, 42 };
    const t = try std.Thread.spawn(
        .{}, preview, .{&row},
    );
    // Register the join before any exit.
    defer t.join();
    if (reject) return error.BadRow;
}

fn readEdge(row: []const u8, i: usize, out: *u8) void {
    out.* = row[i];
}

fn edges() ![2]u8 {
    const row = [_]u8{ 7, 12, 42 };
    var result: [2]u8 = undefined;
    {
        const left = try std.Thread.spawn(
            .{}, readEdge, .{ &row, 0, &result[0] },
        );
        // Join even if spawn fails.
        defer left.join();
        const right = try std.Thread.spawn(
            .{}, readEdge, .{ &row, 2, &result[1] },
        );
        defer right.join();
    }
    return result;
}

pub fn main() !void {
    std.debug.assert(try first(7) == 7);
    std.debug.assert(try grow() == 49);
    std.debug.assert(try score(&.{ 0, 7, 42 }) == 2);
    std.debug.assert(try previewThenGrow() == 2);
    try submit(false);
    submit(true) catch |e| {
        std.debug.assert(e == error.BadRow);
    };
    const pair = try edges();
    std.debug.assert(pair[0] == 7 and pair[1] == 42);
}
