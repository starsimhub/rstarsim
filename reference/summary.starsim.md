# Summarize a sim or multisim

Each result over the whole run: the total of a flow (such as infections)
and the final value of a state.

## Usage

``` r
# S3 method for class 'starsim.sim.Sim'
summary(object, ...)

# S3 method for class 'starsim.run.MultiSim'
summary(object, ...)
```

## Arguments

- object:

  A sim or multisim.

- ...:

  Passed to `object$summarize()`.

## Value

For a sim, a named vector; for a multisim, a data frame of the median,
low and high ends of the range that holds 95\\ the standard deviation of
each result in each scenario.

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
msim <- parallel(Sim(ss$SIR(), stop = 100)$new(solver = "binomial"), n_runs = 20)
summary(msim)
}
```
