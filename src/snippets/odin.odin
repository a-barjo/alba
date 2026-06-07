package main

import "core:fmt"

main :: proc() {
  // calculate factorial
  factorial :: proc(n: int) -> int {
    if n <= 1 {
      return 1
    }
    return n * factorial(n - 1)
  }

  result := factorial(10)
  fmt.println("result:", result)
}
