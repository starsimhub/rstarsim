# Using Starsim from R, and troubleshooting

## Using Starsim from R

Starsim’s [documentation](https://docs.starsim.org) is written for
Python, but every example in it can be written in R:

| Python | R |
|----|----|
| `import starsim as ss` | [`library(starsim)`](https://r.starsim.org/) |
| `ss.Sim(sir, stop=100)` | `Sim(sir, stop = 100)`, or `ss$Sim(sir, stop = 100)` |
| `ss.SIR()` | `ss$SIR()` |
| `sim.run()` | `sim$run()` |
| `sim.results.sir.I` | `sim$results$sir$I` |
| `S, I, R = ss.states('S I R')` | `states("S I R")` |
| `S >> I @ 0.3*I` | `Transition(S, I, rate = 0.3 * I)` |
| `dict(beta=0.3)` | `list(beta = 0.3)` |
| `[0, 15, 65]` | `c(0, 15, 65)` |
| `{0: 0.3, 15: 0.7}` | `list("0" = 0.3, "15" = 0.7)` |
| `None`, `True`, `False` | `NULL`, `TRUE`, `FALSE` |
| `**pars` | a function that makes the sim, e.g. `make_sim <- function(...) Sim(sir, stop = 100, ...)` |

The commonly used functions
([`Sim()`](https://r.starsim.org/reference/starsim-functions.md),
[`Disease()`](https://r.starsim.org/reference/starsim-functions.md),
[`Transition()`](https://r.starsim.org/reference/starsim-functions.md),
[`states()`](https://r.starsim.org/reference/states.md),
[`par()`](https://r.starsim.org/reference/starsim-functions.md),
[`outcome()`](https://r.starsim.org/reference/starsim-functions.md),
[`contacts()`](https://r.starsim.org/reference/starsim-functions.md),
[`vaccinate()`](https://r.starsim.org/reference/starsim-functions.md),
[`modify()`](https://r.starsim.org/reference/starsim-functions.md),
[`parallel()`](https://r.starsim.org/reference/starsim-functions.md),
[`days()`](https://r.starsim.org/reference/starsim-functions.md), and
[`years()`](https://r.starsim.org/reference/starsim-functions.md)) are R
functions; everything else is in `ss`. If you name a variable of your
own after one of them (e.g. `par`), the function is still there as
`ss$par()`.

[`par()`](https://r.starsim.org/reference/starsim-functions.md) is also
R’s own [`par()`](https://r.starsim.org/reference/starsim-functions.md),
for graphical parameters: given a value (`par(0.3)`) or one of Starsim’s
keywords (`par(value = 0.3)`) it makes a Starsim parameter, and given
graphical parameters (`par(mfrow = c(1, 2))`) it calls
[`graphics::par()`](https://rdrr.io/r/graphics/par.html).

### Numbers

R doesn’t distinguish between whole numbers and others (`2` and `2.0`
are the same), but Python does, and some of Starsim’s arguments (such as
`rand_seed`) need whole numbers. The functions above pass whole numbers
as Python integers, as a Python user would type them. Methods (called
with `$`, e.g. `sim$run(n_runs = 20)`) accept whole numbers for most
arguments; if one gives an error such as
`Cannot cast scalar from dtype('float64') to dtype('int64')`, give the
number as an integer, e.g. `2L` rather than `2`.

Likewise, named lists with numbers as names
(`list("0" = 0.3, "15" = 0.7)`) become Python dicts with numbers as keys
in the functions above, but not in methods. For a method, use
`reticulate::py_dict(list(0, 15), list(0.3, 0.7))`, or give the same
thing to a function instead,
e.g. `Disease(..., stratify = list(age = list("0" = 0.3, "15" = 0.7)))`
rather than `sir$stratify(...)`.

### Results

[`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) gives a
sim’s or a multisim’s results as a data frame, and
[`summary()`](https://rdrr.io/r/base/summary.html) summarizes them.
Results can also be used directly: e.g. `sim$results$sir$I$values` is
the number of people infectious at each time point, as an R vector.

## Troubleshooting

If you haven’t installed Starsim yet, see
[Installation](https://r.starsim.org/articles/install.md) first.

### Installation

If
[`install_starsim()`](https://r.starsim.org/reference/install_starsim.md)
fails, try creating your own Python environment (e.g. with `conda` or
`uv`), installing Starsim into it with `pip install starsim`, and then
telling R-Starsim to use it, e.g. for a conda environment called
`my_env`:

``` r

library(starsim)
load_starsim("my_env")
```

To see which Python R-Starsim is using, run
[`reticulate::py_config()`](https://rstudio.github.io/reticulate/reference/py_config.html).

### Loading Starsim

R and Python sometimes come with different versions of the same system
library, and whichever is loaded first is used by both. If loading
Starsim gives an error that mentions a library’s version, such as
`zstd C API versions mismatch` or `GLIBCXX_3.4.30 not found`, start R
with Python’s version of that library loaded first, e.g. (on Linux, with
a conda environment called `r-starsim`):

``` sh
LD_PRELOAD=~/miniconda3/envs/r-starsim/lib/libzstd.so.1 R
```

### Plotting

Plots are drawn on R’s current graphics device, so they appear wherever
R’s own plots do (the RStudio plots pane, a window, R Markdown, or
`Rplots.pdf` when running a script with `Rscript`).

- If a plot doesn’t appear inside a function or a loop, print it:
  `print(sim$plot())`, or use `plot(sim)`, as for a ggplot.
- A plot is drawn at the size of the plotting area when it is made; to
  redraw it at a new size, plot it again.
- To change the size of the text, change Matplotlib’s default font size
  with
  e.g. `sc <- reticulate::import("sciris"); sc$options(fontsize = 8)`.
