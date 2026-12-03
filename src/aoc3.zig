const std = @import("std");
const Io = std.Io;

fn parseLines(filename: []const u8, io: Io, alloc: std.mem.Allocator) !std.ArrayList([]const u8) {
    const file = try std.Io.Dir.cwd().openFile(io, filename, .{});
    defer file.close(io);

    var buffer: [100000]u8 = undefined;
    var reader = file.reader(io, &buffer);

    var lines: std.ArrayList([]const u8) = .empty;
    errdefer lines.deinit(alloc);

    while (try reader.interface.takeDelimiter('\n')) |line| {
        try lines.append(alloc, line);
    }
    return lines;
}

pub fn aoc3(init: std.process.Init, testdata: []const u8) !void {
    const alloc = init.arena.allocator();
    const lines = try parseLines(testdata, init.io, alloc);

    const n = lines.items.len;
    const m = lines.items[0].len;

    var cnt: usize = 0;
    for (0..n) |x| {
        for (0..m) |y| {
            for (1..n) |dx| {
                for (0..m) |dy| {
                    if (dx + dy == 0) continue;
                    if (dx > y) continue;
                    if (dx > y + dy) continue;

                    const X: []const usize = &.{ x, x + dx, x + dx + dy, x + dy };
                    const Y: []const usize = &.{ y, y + dy, y + dy - dx, y - dx };

                    var good: bool = true;

                    for (0..4) |i| {
                        const xx = X[i];
                        const yy = Y[i];
                        if ((xx >= n) or (yy >= m)) {
                            good = false;
                            continue;
                        }
                        if (lines.items[xx][yy] != '#') good = false;
                    }
                    if (good) {
                        cnt += 1;
                    }
                }
            }
        }
    }
    std.debug.print("{}", .{cnt});
}
