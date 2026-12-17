# Check whether Starsim is available

Whether a version of Starsim that R-Starsim supports is installed in the
Python it uses (see
[`load_starsim`](https://r.starsim.org/reference/load_starsim.md)),
without loading Starsim. Useful for code (e.g. examples or tests) that
should only run where Starsim is installed.

## Usage

``` r
starsim_available()
```

## Value

`TRUE` or `FALSE`.

## See also

[`install_starsim`](https://r.starsim.org/reference/install_starsim.md)
to install Starsim.

## Examples

``` r
starsim_available()
#> [1] FALSE
```
