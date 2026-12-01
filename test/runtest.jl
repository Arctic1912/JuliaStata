using LinearAlgebra
include("../src/JuliaStata.jl")

n = 100
x = randn(n)
X = [ones(n) x]
y = 1 .+ 3 .* x .+ 0.5 .* randn(n)

res = JuliaStata.ols(y, X)
JuliaStata.show_ols(res; varnames=["cons", "x"])
