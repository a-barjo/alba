# numerical integration
using Statistics
using Printf

"""
    integrate(f, a, b, n)

Approximate the definite integral of f from a to b
using the trapezoidal rule with n steps.
"""
function integrate(
    f::Function,
    a::Float64,
    b::Float64,
    n::Int = 1000
)
    h = (b - a) / n
    total = (f(a) + f(b)) / 2.0

    for i in 1:(n - 1)
        x = a + i * h
        total += f(x)
    end

    return total * h
end

# test with a simple function
result = integrate(x -> x ^ 2, 0.0, 1.0, 10_000)
@printf "integral = %.6f\n" result
