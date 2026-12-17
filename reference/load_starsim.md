# Load Starsim

Loads Starsim from the given Python environment, and says which version
it is. This is optional: Starsim is loaded the first time it is used,
from the environment made by
[`install_starsim`](https://r.starsim.org/reference/install_starsim.md)
if there is one, or else from the Python on the PATH (the one you get by
typing `python`), or the one given by the `RETICULATE_PYTHON`
environment variable. Call this first to use another environment, or to
check that Starsim loads.

## Usage

``` r
load_starsim(envname = "r-starsim", required = FALSE)
```

## Arguments

- envname:

  Character. The conda environment to use, or `FALSE` to use the Python
  that `reticulate` has already chosen.

- required:

  Logical. Whether to raise an error if the environment cannot be
  activated.

## Value

The version of Starsim, invisibly.

## See also

[`install_starsim`](https://r.starsim.org/reference/install_starsim.md)
to install Starsim.

## Examples

``` r
if (FALSE) { # interactive()
load_starsim()
load_starsim("my_env")
}
```
