const std = @import("std");

fn max(comptime T: type, a: T, b: T) T {
   return if (a > b) a else b;
}

pub fn main() !void {
   var gpa = std.heap.GeneralPurposeAllocator(.{}){};
   defer _ = gpa.deinit();
   const alloc = gpa.allocator();

   const slice = try alloc.dupe(u8, "hello");
   defer alloc.free(slice);

   std.debug.print("{s} {d}\n", .{ slice, max(u8, 1, 2) });
}
