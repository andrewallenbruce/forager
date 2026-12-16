# Generate mock coding/billing data frame

Generate mock coding/billing data frame

## Usage

``` r
mock_claims(rows = 1000L, days = FALSE)
```

## Arguments

- rows:

  `<int>` number of rows to generate

- days:

  `<lgl>` add counts of days between events

## Value

A [tibble](https://tibble.tidyverse.org/reference/tibble-package.html)

## Examples

``` r
mock_claims(rows = 100)
#> # A tibble: 100 × 10
#>    id    payer    charges date_srv   date_rel   date_sub   date_acc   date_adj  
#>    <chr> <fct>      <dbl> <date>     <date>     <date>     <date>     <date>    
#>  1 018   Cigna        98. 2025-12-01 2025-12-09 2025-12-12 2025-12-17 2026-01-04
#>  2 016   Omaha        49. 2025-12-01 2025-12-10 2025-12-13 2025-12-21 2026-01-05
#>  3 031   Highmark    193. 2025-12-01 2025-12-10 2025-12-16 2025-12-19 2026-01-06
#>  4 086   Medicaid     23. 2025-11-30 2025-12-08 2025-12-10 2025-12-16 2026-01-13
#>  5 026   Humana      147. 2025-11-30 2025-12-07 2025-12-11 2025-12-20 2025-12-29
#>  6 077   Medicaid    169. 2025-11-29 2025-12-08 2025-12-14 2025-12-27 2026-01-06
#>  7 052   Wellcare     71. 2025-11-26 2025-12-04 2025-12-10 2025-12-22 2026-01-09
#>  8 009   Cigna       309. 2025-11-26 2025-12-06 2025-12-09 2025-12-18 2025-12-28
#>  9 011   Equitab…    245. 2025-11-26 2025-12-03 2025-12-08 2025-12-15 2025-12-29
#> 10 039   NY Life     207. 2025-11-23 2025-12-01 2025-12-01 2025-12-08 2025-12-26
#> # ℹ 90 more rows
#> # ℹ 2 more variables: date_rec <date>, balance <dbl>
```
