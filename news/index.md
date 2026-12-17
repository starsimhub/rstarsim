# Changelog

## Version 2.0.0 (2026-12-16)

- R-Starsim now uses Starsim v4, in which a model is written as its
  states and the transitions between them, and runs as an ODE, a
  stochastic model, or with agents.
- [`library(starsim)`](https://r.starsim.org/) is all that’s needed:
  Starsim is loaded the first time it is used, from the environment made
  by
  [`install_starsim()`](https://r.starsim.org/reference/install_starsim.md)
  if there is one, or else from the Python on the PATH (no other Python
  is searched for), and
  [`load_starsim()`](https://r.starsim.org/reference/load_starsim.md) is
  only needed to choose another environment. It no longer puts `ss`,
  `sc`, `np`, `pd`, `plt`, `os`, Starsim’s classes, or `reticulate`’s
  functions in the global environment: `ss` is part of the package, and
  the others can be imported with
  [`reticulate::import()`](https://rstudio.github.io/reticulate/reference/import.html).
- The most commonly used parts of Starsim are R functions:
  [`Sim()`](https://r.starsim.org/reference/starsim-functions.md),
  [`MultiSim()`](https://r.starsim.org/reference/starsim-functions.md),
  [`parallel()`](https://r.starsim.org/reference/starsim-functions.md),
  [`Disease()`](https://r.starsim.org/reference/starsim-functions.md),
  [`Transition()`](https://r.starsim.org/reference/starsim-functions.md),
  [`outcome()`](https://r.starsim.org/reference/starsim-functions.md),
  [`par()`](https://r.starsim.org/reference/starsim-functions.md),
  [`contacts()`](https://r.starsim.org/reference/starsim-functions.md),
  [`vaccinate()`](https://r.starsim.org/reference/starsim-functions.md),
  [`modify()`](https://r.starsim.org/reference/starsim-functions.md);
  durations, rates, and probabilities over a time
  ([`days()`](https://r.starsim.org/reference/starsim-functions.md),
  [`weeks()`](https://r.starsim.org/reference/starsim-functions.md),
  [`months()`](https://r.starsim.org/reference/starsim-functions.md),
  [`years()`](https://r.starsim.org/reference/starsim-functions.md),
  [`per()`](https://r.starsim.org/reference/starsim-functions.md),
  [`perday()`](https://r.starsim.org/reference/starsim-functions.md),
  [`perweek()`](https://r.starsim.org/reference/starsim-functions.md),
  [`permonth()`](https://r.starsim.org/reference/starsim-functions.md),
  [`peryear()`](https://r.starsim.org/reference/starsim-functions.md),
  [`probperday()`](https://r.starsim.org/reference/starsim-functions.md),
  [`probperweek()`](https://r.starsim.org/reference/starsim-functions.md),
  [`probpermonth()`](https://r.starsim.org/reference/starsim-functions.md),
  [`probperyear()`](https://r.starsim.org/reference/starsim-functions.md));
  values by group
  ([`by()`](https://r.starsim.org/reference/starsim-functions.md)); and
  demographics
  ([`birth()`](https://r.starsim.org/reference/starsim-functions.md),
  [`death()`](https://r.starsim.org/reference/starsim-functions.md)).
  They pass whole numbers to Python as integers, and named lists with
  numbers as names as dicts with numbers as keys.
  [`par()`](https://r.starsim.org/reference/starsim-functions.md) is
  also [`graphics::par()`](https://rdrr.io/r/graphics/par.html) when
  given graphical parameters, and
  [`by()`](https://r.starsim.org/reference/starsim-functions.md) is also
  [`base::by()`](https://rdrr.io/r/base/by.html) when given a function.
- `states("S I R")` makes the states S, I and R, and puts them in scope.
- [`Class()`](https://r.starsim.org/reference/Class.md) defines a class
  of Starsim’s in R, as `class Wealth(ss.Module):` does in Python: a
  module written as code, with its parameters, states, and methods as R
  functions, which get Starsim’s objects as they are. Starsim’s arrays
  and results can be indexed and assigned to with `[` and `[<-`.
- R functions given to Starsim (e.g. as a rate) keep their arguments,
  which Starsim reads. Sims that call one are run one after another in
  the R session by
  [`parallel()`](https://r.starsim.org/reference/starsim-functions.md)
  and `msim$run()` (`workers = 1`, with a message), since Starsim’s
  worker processes can’t call R and would otherwise wait for ever.
- What these functions make is named after R’s variables, as in Python:
  `Disease(infection, recovery)` names its transitions `infection` and
  `recovery`, and `beta <- par(0.3)` is the parameter `beta`, without
  `name=`.
- Methods of sims, modules, multisims and fits (`sim$new()`,
  `disease$stratify()`, …) take R values as these functions do, and
  return R values: a table as a data frame (e.g. `fit$summarize()`), and
  text such as `sim$equations()` and `sim$describe()` printed as text. A
  table that Starsim prints and returns is shown once.
- Starsim’s dictionaries (`sim$diseases`, `sim$interventions`) and a
  multisim’s sims can be indexed by position, from 0 as in Python
  (`sim$interventions[[0]]`); `as.list(msim$sims)` gives the sims as an
  R list, e.g. to loop over.
- R’s math functions ([`sqrt()`](https://rdrr.io/r/base/MathFun.html),
  [`exp()`](https://rdrr.io/r/base/Log.html),
  [`log()`](https://rdrr.io/r/base/Log.html),
  [`floor()`](https://rdrr.io/r/base/Round.html),
  [`round()`](https://rdrr.io/r/base/Round.html),
  [`atan()`](https://rdrr.io/r/base/Trig.html), …) can be used in rates,
  as NumPy’s can in Python.
- `jit(sim)` compiles a sim with JAX into an R function of its
  parameters that returns its results as R vectors, or as matrices for
  many values at once.
- `ssl` is Starsim’s library of diseases and networks, as
  `import starsim.library as ssl` in Python (`ssl$Measles()`).
- [`plot()`](https://rdrr.io/r/graphics/plot.default.html) plots sims,
  multisims, fits and results on R’s graphics device, so plots appear in
  the console, RStudio, and R Markdown alike, and figures from
  `sim$plot()` and the like appear when printed.
- [`as.data.frame()`](https://rdrr.io/r/base/as.data.frame.html) gives
  the results of a sim or multisim as a data frame, and
  [`summary()`](https://rdrr.io/r/base/summary.html) summarizes them;
  dates are `Date`s.
- `init_starsim()` is renamed
  [`install_starsim()`](https://r.starsim.org/reference/install_starsim.md),
  as in other packages that use Python (`install_tensorflow()`,
  `install_keras()`). It says what it will install and asks first in an
  interactive session (`ask = FALSE` to skip). It and
  [`reinstall_starsim()`](https://r.starsim.org/reference/reinstall_starsim.md)
  take `package`, to install a particular version of Starsim.
- [`starsim_available()`](https://r.starsim.org/reference/starsim_available.md)
  says whether a supported version of Starsim can be found, without
  loading it.
- The vignettes are rewritten for Starsim v4: a first model, then age
  groups, interventions, and fitting.

## Version 1.1.0 (2026-04-14)

- Updated to use new version of `reticulate`.

## Version 1.0.0 (2024-11-19)

- Initial release of R-Starsim, an R wrapper for
  [Starsim](https://starsim.org).
- Three exported functions: `init_starsim()`,
  [`reinstall_starsim()`](https://r.starsim.org/reference/reinstall_starsim.md),
  and
  [`load_starsim()`](https://r.starsim.org/reference/load_starsim.md).
- Automatic Miniconda installation and conda environment setup via
  `reticulate`.
- Convenience shortcuts for core Starsim classes (`Sim`, `Disease`,
  `Network`, etc.) in the global environment.
- Vignettes covering installation, simple usage, advanced usage (custom
  SEIR module), and troubleshooting.
