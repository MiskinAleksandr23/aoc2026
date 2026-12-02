const std = @import("std");
const Io = std.Io;

const aoc1 = @import("aoc1.zig").aoc1;

pub fn main(init: std.process.Init) !void {
    try aoc1(init, "tests/1/private.txt");
}
