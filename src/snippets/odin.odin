package main

import "core:fmt"
import "core:mem"

Vec2 :: union { [2]f32, struct { x, y: f32 } }

main :: proc() {
   arena: mem.Arena
   defer mem.arena_destroy(&arena)
   alloc := mem.arena_allocator(&arena)

   v := Vec2([2]f32{1, 2})
   fmt.println(v)
}
