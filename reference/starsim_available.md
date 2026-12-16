# Check whether Starsim is available

Whether Python and a version of Starsim that R-Starsim supports can be
found, without loading Starsim. Useful for code (e.g. examples or tests)
that should only run where Starsim is installed.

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
