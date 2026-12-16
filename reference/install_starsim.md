# Install Starsim

Installs Starsim, with Python if needed: installs Miniconda (if it is
not there), creates a conda environment, and installs Starsim into it.
This only needs to be run once; after that,
[`library(starsim)`](https://r.starsim.org/) is all that's needed.

## Usage

``` r
install_starsim(
  ...,
  envname = "r-starsim",
  required = FALSE,
  package = "starsim",
  python_version = "3.14",
  ask = interactive()
)
```

## Arguments

- ...:

  Passed to
  [`reticulate::py_install()`](https://rstudio.github.io/reticulate/reference/py_install.html).

- envname:

  Character. The conda environment to create and install Starsim into.

- required:

  Logical. Whether to raise an error if the environment cannot be
  activated.

- package:

  Character. What to install, as given to pip: e.g. `"starsim==4.0.3"`
  for a particular version, or a Git URL.

- python_version:

  Character. The version of Python for a new environment (any that
  Starsim supports).

- ask:

  Logical. Whether to ask before installing anything.

## Value

`NULL`, invisibly; called to install Starsim.

## Details

This downloads and installs software (Miniconda, Python, and Python
packages) into
[`reticulate::miniconda_path()`](https://rstudio.github.io/reticulate/reference/miniconda_path.html).
In an interactive session it says what it will install and asks first;
scripts can skip the question with `ask = FALSE`, and non-interactive
sessions never ask.

## See also

[`load_starsim`](https://r.starsim.org/reference/load_starsim.md) to use
another environment,
[`reinstall_starsim`](https://r.starsim.org/reference/reinstall_starsim.md)
to update Starsim.

## Examples

``` r
if (FALSE) { # interactive()
install_starsim()
install_starsim(ask = FALSE) # In a script, without asking
}
```
