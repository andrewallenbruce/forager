# Calculate Average Days in AR

Calculate Average Days in AR

## Usage

``` r
avg_dar(.data, date, gct, earb, dart = 35, by = c("month", "quarter"))
```

## Arguments

- .data:

  `<data.frame>` or `<tibble>`

- date:

  column of `<date>`s

- gct:

  `<dbl>` column of total Gross Charges

- earb:

  `<dbl>` column of ending accounts receivable balances

- dart:

  `[numeric]` Target Days in AR, default is `35` days

- by:

  `[character]` string specifying the calculation period; one of
  `"month"`, `"quarter"`, or `"year"`; defaults to `"month"`

## Value

a [tibble](https://tibble.tidyverse.org/reference/tibble-package.html)

## Examples

``` r
(x <- dar_ex())
#> # A tibble: 12 × 3
#>    date       gross_charges ending_ar
#>    <date>             <dbl>     <dbl>
#>  1 2026-01-01       325982.   288433.
#>  2 2026-02-01       297732.   307871.
#>  3 2026-03-01       198655.   253977.
#>  4 2026-04-01       186048.   183685.
#>  5 2026-05-01       123654.   204228.
#>  6 2026-06-01       131440.   203460.
#>  7 2026-07-01       153992.   182771.
#>  8 2026-08-01       156976.   169634.
#>  9 2026-09-01       146878.   179348.
#> 10 2026-10-01       163799.   178051.
#> 11 2026-11-01       151411.   162757.
#> 12 2026-12-01       169094.   199849.
avg_dar(x, date, gross_charges, ending_ar, 35, "month")
#> # A tibble: 12 × 15
#>    date         gct  earb  ndip   adc  dart   dar dar_pass ratio_id…¹ ratio_ac…²
#>    <date>     <dbl> <dbl> <int> <dbl> <dbl> <dbl> <lgl>         <dbl>      <dbl>
#>  1 2026-01-01 3.3e5 2.9e5    31 1.1e4    35   27. TRUE            1.1       0.88
#>  2 2026-02-01 3.0e5 3.1e5    28 1.1e4    35   29. TRUE            1.2       1.0 
#>  3 2026-03-01 2.0e5 2.5e5    31 6.4e3    35   40. FALSE           1.1       1.3 
#>  4 2026-04-01 1.9e5 1.8e5    30 6.2e3    35   30. TRUE            1.2       0.99
#>  5 2026-05-01 1.2e5 2.0e5    31 4.0e3    35   51. FALSE           1.1       1.7 
#>  6 2026-06-01 1.3e5 2.0e5    30 4.4e3    35   46. FALSE           1.2       1.5 
#>  7 2026-07-01 1.5e5 1.8e5    31 5.0e3    35   37. FALSE           1.1       1.2 
#>  8 2026-08-01 1.6e5 1.7e5    31 5.1e3    35   33. TRUE            1.1       1.1 
#>  9 2026-09-01 1.5e5 1.8e5    30 4.9e3    35   37. FALSE           1.2       1.2 
#> 10 2026-10-01 1.6e5 1.8e5    31 5.3e3    35   34. TRUE            1.1       1.1 
#> 11 2026-11-01 1.5e5 1.6e5    30 5.0e3    35   32. TRUE            1.2       1.1 
#> 12 2026-12-01 1.7e5 2.0e5    31 5.5e3    35   37. FALSE           1.1       1.2 
#> # ℹ abbreviated names: ¹​ratio_ideal, ²​ratio_actual
#> # ℹ 5 more variables: ratio_diff <dbl>, earb_target <dbl>, earb_diff <dbl>,
#> #   gct_pct <dbl>, earb_pct <dbl>
avg_dar(x, date, gross_charges, ending_ar, 40, "quarter")
#> # A tibble: 4 × 15
#>   date         earb   gct  ndip   adc  dart   dar dar_pass ratio_id…¹ ratio_ac…²
#>   <date>      <dbl> <dbl> <int> <dbl> <dbl> <dbl> <lgl>         <dbl>      <dbl>
#> 1 2026-03-01  2.5e5 8.2e5    90 9137.    40   28. TRUE           0.44       0.31
#> 2 2026-06-01  2.0e5 4.4e5    91 4848.    40   42. FALSE          0.44       0.46
#> 3 2026-09-01  1.8e5 4.6e5    92 4977.    40   36. TRUE           0.43       0.39
#> 4 2026-12-01  2.0e5 4.8e5    92 5264.    40   38. TRUE           0.43       0.41
#> # ℹ abbreviated names: ¹​ratio_ideal, ²​ratio_actual
#> # ℹ 5 more variables: ratio_diff <dbl>, earb_target <dbl>, earb_diff <dbl>,
#> #   gct_pct <dbl>, earb_pct <dbl>
```
