const std = @import("std");
const Io = std.Io;

const aoc1 = @import("aoc1.zig").aoc1;
const aoc2 = @import("aoc2.zig").aoc2;

pub fn main(init: std.process.Init) !void {
    try aoc1(init, "tests/1/private.txt");
    try aoc2(init, "tests/2/private.txt");
}
