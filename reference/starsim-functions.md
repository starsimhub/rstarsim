# The commonly used parts of Starsim

These are Starsim's own functions and classes, with the same arguments
as in Python: e.g. `Sim(sir, stop = 100)` in R is
`ss.Sim(sir, stop=100)` in Python, and `Sim` is the same as `ss$Sim`.
They take R values as a Python user would type them: whole numbers are
integers (`n_runs = 20`), vectors are lists (`ages = c(0, 15, 65)`),
named lists are dicts, with numbers as names giving numbers as keys
(`list("0" = 0.3, "65" = 0.1)` is `{0: 0.3, 65: 0.1}`), and `NULL` is
`None`. See the [Starsim documentation](https://docs.starsim.org) for
each one's arguments.

## Usage

``` r
Sim(...)

MultiSim(...)

parallel(...)

Disease(...)

Transition(...)

outcome(...)

days(...)

years(...)

weeks(...)

months(x, ...)

per(...)

perday(...)

perweek(...)

permonth(...)

peryear(...)

probperday(...)

probperweek(...)

probpermonth(...)

probperyear(...)

birth(...)

death(...)

by(...)

contacts(...)

vaccinate(...)

modify(...)

par(...)

jit(...)
```

## Arguments

- ...:

  Arguments, as for the same function in Python.

- x:

  For `months`, the duration, or a date for R's own `months()`.

## Value

A Starsim object (a Python object, see `reticulate`).

## Details

Everything else in Starsim is in
[`ss`](https://r.starsim.org/reference/ss.md), as is each of these, e.g.
if a variable of your own is called `Sim`.

- **Models:** `Disease`, `Transition`, `outcome`, and
  [`states`](https://r.starsim.org/reference/states.md)

- **Parameters and time:** `par` (see below); durations, `days`,
  `weeks`, `months`, `years`; rates, `per`, `perday`, `perweek`,
  `permonth`, `peryear`; probabilities over a time, `probperday`,
  `probperweek`, `probpermonth`, `probperyear`; and values by group,
  `by` (see below)

- **Demographics:** `birth`, `death`

- **Contacts and interventions:** `contacts`, `vaccinate`, `modify`

- **Running:** `Sim`, `MultiSim`, `parallel`, and `jit` (see below)

- **In rates:** R's math functions of an expression (`sqrt(I$frac)`,
  [`exp()`](https://rdrr.io/r/base/Log.html),
  [`log()`](https://rdrr.io/r/base/Log.html),
  [`floor()`](https://rdrr.io/r/base/Round.html),
  [`round()`](https://rdrr.io/r/base/Round.html),
  [`atan()`](https://rdrr.io/r/base/Trig.html), ...) are NumPy's, as in
  Python (for the smaller of two values, `np$minimum(x, 0.5)`, with
  `np <- reticulate::import("numpy")`)

`par` is also R's
[`graphics::par()`](https://rdrr.io/r/graphics/par.html), which it calls
when it is given graphical parameters (`par(mfrow = c(1, 2))`) or
nothing: it is Starsim's when its first argument is a value
(`par(0.3, bounds = c(0.1, 1))`) or it is given one of Starsim's
keywords (`value`, `bounds`, `prior`, ...). Likewise `by` is also R's
[`base::by()`](https://rdrr.io/r/base/by.html), which it calls when it
is given a function (`by(df, df$group, summary)`); otherwise it is
Starsim's (`by(age = c(0.8, 0.9, 0.95))`). And `months` is also R's
[`base::months()`](https://rdrr.io/r/base/weekday.POSIXt.html), which it
calls when it is given a date (`months(Sys.Date())`).

`jit(sim)` compiles a sim run as an ODE with JAX, as `ss.jit(sim)` does
in Python, and returns an R function of its parameters, by name, that
returns its results as a named list: a vector for each result, or, given
a vector of values, a matrix with a row for each. For a model run many
times (e.g. thousands of values of a parameter), this is much faster
than running a sim for each. It needs JAX
(`install_starsim(package = "starsim[jax]")`).

## See also

[`states`](https://r.starsim.org/reference/states.md),
[`ss`](https://r.starsim.org/reference/ss.md), and
[`plot()`](https://rdrr.io/r/graphics/plot.default.html),
[`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) and
[`summary()`](https://rdrr.io/r/base/summary.html), which work on sims,
multisims, fits and results.

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
states("S I R")
beta <- par(0.3, bounds = c(0.1, 1))
sir <- Disease(
  infection = Transition(S, I, rate = beta * I),
  recovery  = Transition(I, R, dur = days(10))
)
sim <- Sim(sir, stop = days(100))
sim$run()
plot(sim)

if (reticulate::py_module_available("jax")) { # Compiled, for many runs (needs JAX)
  run <- jit(sim, results = "I")
  peaks <- apply(run(beta = seq(0.1, 1, by = 0.1))$I, 1, max)
}
}
```
