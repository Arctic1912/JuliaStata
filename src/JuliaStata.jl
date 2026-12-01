module JuliaStata

using LinearAlgebra  # 矩阵求逆、转置OLS必须

"""
    ols(y::Vector, X::Matrix)

Ordinary Least Squares estimation.

# Arguments
- `y::Vector`: dependent variable (n×1)
- `X::Matrix`: regressor matrix (n×k), **manually add a column of ones for intercept**

# Return
NamedTuple with:
- β: coefficient vector
- ŷ: fitted values
- û: residuals
- σ²: variance of residuals
- se: standard errors of coefficients
- R²: R-squared
"""
function ols(y::Vector, X::Matrix)
    n, k = size(X)
    @assert length(y) == n "y length must match row count of X"

    # OLS core formula
    β = (X' * X) \ (X' * y)
    ŷ = X * β
    û = y - ŷ

    # Variance and standard error
    σ² = dot(û, û) / (n - k)
    Vβ = σ² * inv(X' * X)
    se = sqrt.(diag(Vβ))

    # R²
    ȳ = mean(y)
    SST = dot(y .- ȳ, y .- ȳ)
    SSE = dot(û, û)
    R² = 1 - SSE / SST

    return (β=β, ŷ=ŷ, û=û, σ²=σ², se=se, R²=R²)
end

end # module JuliaStata
