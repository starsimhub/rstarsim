# Plot a sim, multisim, fit, or result

Plots with Starsim's own plots, as `x$plot()` does, on the current R
graphics device (so they appear in the console, RStudio, and R Markdown
alike). A figure made by Starsim or Matplotlib (e.g. by `x$plot()`)
appears when it is printed, as a ggplot does.

## Usage

``` r
# S3 method for class 'matplotlib.figure.Figure'
print(x, ...)
```

## Arguments

- x:

  A sim (or one of its modules), multisim, fit, result, or figure.

- ...:

  Passed to `x$plot()`.

## Value

The Matplotlib figure, invisibly.

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
sim <- Sim(ss$SIR(), stop = 100)
sim$run()
plot(sim)
sim$plot() # The same, at the top level, where it is printed
}
```
