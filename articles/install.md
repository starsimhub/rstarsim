# Installation

R-Starsim is an R package that runs Starsim, which is written in Python.
Installing it takes two steps: the R package, then Starsim itself (and
Python, if you don’t already have it).

1.  Install the R package, with `devtools` if you haven’t already got
    it:

``` r

install.packages("devtools")
devtools::install_github("starsimhub/rstarsim")
```

2.  Install Starsim. This installs Python too if needed (specifically
    Miniconda), and creates a Python environment called `r-starsim` for
    Starsim. It may take a few minutes, depending on your computer and
    internet connection, but only needs to be done once.

``` r

library(starsim)
install_starsim()
```

3.  Check that it works, by running Starsim’s demo, which runs a sim,
    and plotting the results:

``` r

library(starsim)
sim <- ss$demo(plot = FALSE)
plot(sim)
```

From now on, [`library(starsim)`](https://r.starsim.org/) is all you
need: Starsim is loaded the first time it is used.

## Updating Starsim

To update Starsim to its latest version, use:

``` r

reinstall_starsim()
```

To install a particular version, give it as pip would,
e.g. `reinstall_starsim(package = "starsim==4.0.3")`. (To update
R-Starsim itself, run `devtools::install_github("starsimhub/rstarsim")`
again.)

## Using your own Python

If you already have Starsim installed in a Python environment of your
own, skip
[`install_starsim()`](https://r.starsim.org/reference/install_starsim.md),
and say which environment to use before using Starsim, e.g. for a conda
environment called `my_env`:

``` r

library(starsim)
load_starsim("my_env")
#> Starsim 4.0.3 loaded from /home/me/miniconda3/envs/my_env/bin/python
```

For other kinds of environment (such as a virtual environment or a
particular Python), use `reticulate` to choose it,
e.g. `reticulate::use_virtualenv("~/my_venv")` or
`reticulate::use_python("/usr/bin/python3")`, before using Starsim. It
must be a version of Python that Starsim supports.

## Next steps

See [A first model](https://r.starsim.org/articles/simple.md) to make
and run your first model. If you run into problems, see
[Troubleshooting](https://r.starsim.org/articles/troubleshooting.md).
