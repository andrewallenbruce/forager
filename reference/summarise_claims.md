# Summarise mock coding/billing data frame

Summarise mock coding/billing data frame

## Usage

``` r
summarise_claims(.data, vars = c(dplyr::starts_with("days_"), dar))
```

## Arguments

- .data:

  `[data.frame]` data generated from `prep_claims(mock_claims())`

- vars:

  `[character]` variables to summarise, e.g. `c(days_srv, days_rec)`

## Value

A [tibble](https://tibble.tidyverse.org/reference/tibble-package.html)

## Examples

``` r
x <- mock_claims(5000)
x
#> # A tibble: 5,000 × 10
#>    id    payer    charges date_srv   date_rel   date_sub   date_acc   date_adj  
#>    <chr> <fct>      <dbl> <date>     <date>     <date>     <date>     <date>    
#>  1 1374  Lincoln     301. 2025-12-01 2025-12-08 2025-12-08 2025-12-15 2025-12-25
#>  2 4063  Lincoln      39. 2025-12-01 2025-12-11 2025-12-12 2025-12-14 2025-12-30
#>  3 1120  Oscar       120. 2025-12-01 2025-12-10 2025-12-19 2025-12-25 2026-01-04
#>  4 3714  Aetna        14. 2025-12-01 2025-12-11 2025-12-12 2025-12-16 2026-01-04
#>  5 2853  Medicaid     19. 2025-12-01 2025-12-09 2025-12-11 2025-12-19 2026-01-08
#>  6 2359  Oscar        17. 2025-12-01 2025-12-12 2025-12-16 2025-12-23 2026-01-05
#>  7 2859  Molina      148. 2025-12-01 2025-12-09 2025-12-13 2025-12-20 2026-01-08
#>  8 2702  Allianz     154. 2025-12-01 2025-12-08 2025-12-11 2025-12-17 2025-12-25
#>  9 2579  Molina      248. 2025-12-01 2025-12-10 2025-12-10 2025-12-18 2026-01-01
#> 10 4867  GuideWe…     77. 2025-12-01 2025-12-08 2025-12-08 2025-12-17 2025-12-27
#> # ℹ 4,990 more rows
#> # ℹ 2 more variables: date_rec <date>, balance <dbl>

x <- prep_claims(x)
x
#> # A tibble: 5,000 × 13
#>    id    payer      charges balance date_srv   aging_bin   dar days_rel days_sub
#>    <chr> <fct>        <dbl>   <dbl> <date>     <fct>     <int>    <int>    <int>
#>  1 0001  Omaha         374.    374. 2025-10-26 31-60        34        8        4
#>  2 0002  Highmark      105.    105. 2025-09-18 0-30         28        7        2
#>  3 0003  Cigna         185.      0  2025-09-28 31-60        42        6        2
#>  4 0004  Bright        139.    139. 2025-10-10 31-60        34       10        1
#>  5 0005  Mass Mutu…    165.      0  2025-11-14 31-60        37       10        2
#>  6 0006  Lincoln       256.    256. 2025-11-23 31-60        34        7        2
#>  7 0007  Mass Mutu…    234.      0  2025-11-10 31-60        31        8        0
#>  8 0008  Allianz        22.     22. 2025-10-05 31-60        32        9        5
#>  9 0009  Cigna         340.    340. 2025-09-22 31-60        34        7        0
#> 10 0010  American      160.      0  2025-11-12 31-60        35        8        2
#> # ℹ 4,990 more rows
#> # ℹ 4 more variables: days_acc <int>, days_adj <int>, days_rec <int>,
#> #   dates <list>

summarise_claims(x) |>
 dplyr::glimpse()
#> Rows: 1
#> Columns: 9
#> $ n_claims      <int> 5000
#> $ gross_charges <dbl> 664468.7
#> $ ending_ar     <dbl> 439367.1
#> $ mean_rel      <dbl> 8.4854
#> $ mean_sub      <dbl> 2.9998
#> $ mean_acc      <dbl> 7.4984
#> $ mean_adj      <dbl> 14.971
#> $ mean_rec      <dbl> NA
#> $ mean_dar      <dbl> 34.699

dplyr::group_by(x,
  year = ymd::year(date_srv),
  month = ymd::month(date_srv)) |>
 summarise_claims() |>
 dplyr::glimpse()
#> Rows: 4
#> Columns: 11
#> $ year          <int> 2025, 2025, 2025, 2025
#> $ month         <int> 9, 10, 11, 12
#> $ n_claims      <int> 846, 2054, 2044, 56
#> $ gross_charges <dbl> 109769.498, 278150.066, 269611.122, 6937.998
#> $ ending_ar     <dbl> 73411.289, 181464.506, 181038.272, 3453.035
#> $ mean_rel      <dbl> 8.388889, 8.525803, 8.480431, 8.642857
#> $ mean_sub      <dbl> 3.041371, 3.000487, 2.992661, 2.607143
#> $ mean_acc      <dbl> 7.472813, 7.555988, 7.480920, 6.410714
#> $ mean_adj      <dbl> 14.79669, 15.01461, 14.94912, 16.80357
#> $ mean_rec      <dbl> NA, NA, NA, NA
#> $ mean_dar      <dbl> 34.45626, 34.87196, 34.61693, 35.01786
```
