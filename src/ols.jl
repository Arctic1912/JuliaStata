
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
- t: t-statistics
- p: p-values (t distribution, df = n-k)
- ci95: 95% confidence interval matrix
- R²: R-squared
- n: sample size
- k: number of regressors
- df: degrees of freedom
"""
function ols(y::Vector, X::Matrix)
    n, k = size(X)
    @assert length(y) == n "y length must match row count of X"
    β = (X' * X) \ (X' * y)
    ŷ = X * β
    û = y - ŷ

    σ² = dot(û, û) / (n - k)
    Vβ = σ² * inv(X' * X)
    se = sqrt.(diag(Vβ))

    df = n - k
    t = β ./ se
    td = TDist(df)
    p = 2 .* (1 .- cdf.(td, abs.(t)))
    crit = quantile(td, 0.975)
    ci95 = [β - crit .* se   β + crit .* se]

    ȳ = mean(y)
    SST = dot(y .- ȳ, y .- ȳ)
    SSE = dot(û, û)
    R² = 1 - SSE / SST

    return (; β, ŷ, û, σ², se, t, p, ci95, R², n, k, df)
end

"""
    show_ols(res; varnames=nothing)

打印OLS回归结果表
"""
function show_ols(res; varnames=nothing)
    β, se, t, p, ci95, R², n, k, df = res.β, res.se, res.t, res.p, res.ci95, res.R², res.n, res.k, res.df
    if varnames === nothing
        varnames = ["var$i" for i in 1:k]
    end
    println("="^96)
    println("OLS Regression Results")
    println("="^96)
    @printf("Sample size (n): %-6d   Number of variables (k): %-4d   DF: %-4d\n", n, k, df)
    @printf("R-squared: %.4f\n", R²)
    println("-"^96)
    @printf("%-14s %12s %12s %12s %12s %22s\n",
            "Variable", "Coef.", "Std.Err.", "t", "P>|t|", "[95% Conf. Interval]")
    println("-"^96)
    for i in 1:k
        @printf("%-14s %12.4f %12.4f %12.4f %12.4f [%10.4f , %10.4f]\n",
                varnames[i], β[i], se[i], t[i], p[i], ci95[i,1], ci95[i,2])
    end
    println("="^96)
    return nothing
end
