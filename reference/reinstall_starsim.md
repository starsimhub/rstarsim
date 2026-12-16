# Reinstall Starsim

Reinstalls Starsim into its conda environment: to update it, change its
version, or repair an installation.

## Usage

``` r
reinstall_starsim(..., envname = "r-starsim", package = "starsim")
```

## Arguments

- ...:

  Passed to
  [`reticulate::py_install()`](https://rstudio.github.io/reticulate/reference/py_install.html).

- envname:

  Character. The conda environment to create and install Starsim into.

- package:

  Character. What to install, as given to pip: e.g. `"starsim==4.0.3"`
  for a particular version, or a Git URL.

## Value

`NULL`, invisibly; called to reinstall Starsim.

## See also

[`install_starsim`](https://r.starsim.org/reference/install_starsim.md)
for the first installation.

## Examples

``` r
if (FALSE) { # interactive()
reinstall_starsim()
reinstall_starsim(package = "git+https://github.com/starsimhub/starsim.git@v4")
}
```
