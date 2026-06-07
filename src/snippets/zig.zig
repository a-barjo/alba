const std = @import("std");
const stdout = std.io.getStdOut().writer();

pub fn main() void {
  const name: []const u8 = "zig";
  var count: u32 = 0;

  while (count < 3) : (count += 1) {
    stdout.print("hello {s}\n", .{name}) catch unreachable;
  }

  if (count == 3) {
    @panic("done");
  }

  const result = @as(u64, @intCast(count));
  _ = result;
}
