module JuliaStata

using LinearAlgebra
using Statistics
using Distributions
using Printf

# 载入ols实现
include("ols.jl")

# 对外导出
export ols, show_ols

end # module

