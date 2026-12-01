const std = @import("std");
const Io = std.Io;

pub fn parseNumbers(filename: []const u8, io: Io, alloc: std.mem.Allocator) !std.ArrayList(u64) {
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

const Pair = struct {
    counter: u64,
    number: u64,

    pub fn lessThen(_: void, lhs: Pair, rhs: Pair) bool {
        return lhs.counter < rhs.counter;
    }
};

pub fn main(init: std.process.Init) !void {
    const testdata = "tests/aoc/1/private.txt";
    const alloc = init.arena.allocator();
    var numbers = try parseNumbers(testdata, init.io, alloc);
    defer numbers.deinit(alloc);

    var sr = std.ArrayList(Pair).empty;
    var cnt = std.AutoHashMap(u64, u64).init(alloc);

    for (numbers.items) |item| {
        const result = try cnt.getOrPut(item);
        result.value_ptr.* += 1;
    }
    var start = cnt.iterator();
    while (start.next()) |item| {
        try sr.append(alloc, Pair{
            .counter = item.value_ptr.*,
            .number = item.key_ptr.*,
        });
    }
    std.mem.sort(Pair, sr.items, {}, Pair.lessThen);
    std.mem.reverse(Pair, sr.items);

    std.debug.assert(sr.items.len >= 3);
    std.debug.print("{}", .{sr.items[0].number *
        sr.items[1].number *
        sr.items[2].number});
}
