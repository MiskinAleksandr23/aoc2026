const std = @import("std");
const Io = std.Io;

fn parseNumbers(filename: []const u8, io: Io, alloc: std.mem.Allocator) !std.ArrayList(u64) {
    const file = try std.Io.Dir.cwd().openFile(io, filename, .{});
    defer file.close(io);

    var buffer: [4096]u8 = undefined;
    var reader = file.reader(io, &buffer);

    var numbers: std.ArrayList(u64) = .empty;
    errdefer numbers.deinit(alloc);

    while (try reader.interface.takeDelimiter('\n')) |line| {
        try numbers.append(alloc, try std.fmt.parseInt(u64, line, 10));
    }
    return numbers;
}

pub fn aoc2(init: std.process.Init, testdata: []const u8) !void {
    const alloc = init.arena.allocator();
    _ = alloc;
    _ = testdata;
}
