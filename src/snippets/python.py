from functools import cache

@cache
def fib(n: int) -> int:
   return n if n < 2 else fib(n - 1) + fib(n - 2)

squares = [x * x for x in range(10)]
print(f"fib(42)={fib(42)}, squares={squares}")
