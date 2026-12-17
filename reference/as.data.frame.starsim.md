# Results as a data frame

A sim's results, one row per time point, with a column for each result
(named `<module>_<result>`, e.g. `sir_I`) and the time in the first; or
a multisim's, one row per time point, result, scenario, and quantile.
Dates are `Date`s.

## Usage

``` r
# S3 method for class 'starsim.internals.modules.Base'
as.data.frame(x, row.names = NULL, optional = FALSE, ...)
```

## Arguments

- x:

  A sim, multisim, or result (e.g. `sim$results$sir`).

- row.names, optional:

  Not used.

- ...:

  Passed to `x$to_df()`.

## Value

A data frame.

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
sim <- Sim(ss$SIR(), stop = 100)
sim$run()
df <- as.data.frame(sim)
plot(df$time, df$sir_I, type = "l")
}
```
