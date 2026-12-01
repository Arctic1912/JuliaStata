# README（English）

## JuliaStata
A minimal OLS regression toolkit written in Julia, inspired by Stata.

This package implements ordinary least squares estimation with formatted result output, designed for teaching and numerical econometrics practice.

## Features
- OLS coefficient estimation
- Standard t-statistics, p-values, 95% confidence intervals
- R², residuals and fitted values
- Pretty printed regression table (similar to Stata output)
- Lightweight, no heavy dependencies

## Project Structure
```julia
JuliaStata/
├── src/
│   ├── JuliaStata.jl   # Module entry
│   └── ols.jl          # Core OLS implementation
└── test/
    └── runtest.jl      # Demo script
```

## Quick Start
### 1. Load the module
```julia
using Revise
using JuliaStata
using LinearAlgebra
```

### 2. Prepare data
> Note: You need manually add a constant column of ones for intercept.
```julia
n = 100
x = randn(n)
X = [ones(n) x]   # constant + regressor
y = 1 .+ 3 .* x .+ 0.5 .* randn(n)
```

### 3. Run regression and show results
```julia
res = JuliaStata.ols(y, X)
JuliaStata.show_ols(res; varnames=["cons", "x"])
```

## Returned NamedTuple fields
```julia
res.β        # coefficients
res.se       # standard errors
res.t        # t statistics
res.p        # p-values
res.ci95     # 95% confidence interval
res.R²       # R-squared
res.û        # residuals
res.ŷ        # fitted values
res.n, res.k, res.df
```

## Roadmap
- [ ] HC1 robust standard errors
- [ ] Variance Inflation Factor (VIF)
- [ ] DW test for autocorrelation
- [ ] Formula interface (like `ols(y ~ x)`)

## License
MIT

# README（中文）
JuliaStata 受 Stata 风格启发、基于 Julia 实现的极简 OLS 工具包，面向计量教学与数值实验。

## 功能
- 普通最小二乘估计
- t 统计量、p 值、95% 置信区间
- 可决系数 R²、残差、拟合值
- 格式化打印回归表格，输出风格贴近 Stata
- 依赖轻量，适合课堂演示、DSGE/计量配套编程练习

## 目录结构
```julia
JuliaStata/
├── src/
│   ├── JuliaStata.jl   # 模块入口
│   └── ols.jl          # OLS核心实现
└── test/
    └── runtest.jl      # 测试示例
```

## 使用示例
```julia
using Revise
using JuliaStata
using LinearAlgebra
```
### 构造数据，手动添加常数项
```julia
n = 100
x = randn(n)
X = [ones(n) x]
y = 1 .+ 3 .* x .+ 0.5 .* randn(n)
```
### 回归 + 输出结果
```julia
res = JuliaStata.ols(y, X)
JuliaStata.show_ols(res; varnames=["cons", "x"])
```

### 返回结果字段：
```julia
- `β`：系数
- `se`：标准误
- `t`：t统计量
- `p`：p值
- `ci95`：95%置信区间
- `R²`：可决系数
- `û`：残差，`ŷ`：拟合值
- `n,k,df`：样本量、变量数、自由度
```
## 开发计划
- [ ] HC1 稳健标准误
- [ ] VIF 多重共线性检验
- [ ] DW 自相关检验
- [ ] 公式语法接口 `ols(y ~ x)`

## 许可证
MIT
```julia
直接复制保存成 `README.md` 放到仓库根目录，一起 commit 上传即可。
你偏好中文还是英文版本？我可以微调排版。
```
