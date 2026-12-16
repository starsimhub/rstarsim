# Starsim, as a Python module

All of Starsim, as in Python's `import starsim as ss`: e.g. `ss$Sim()`
in R is `ss.Sim()` in Python. It is loaded the first time it is used.
The most commonly used parts of Starsim are also R functions in this
package (see
[`Sim`](https://r.starsim.org/reference/starsim-functions.md)); `ss` has
everything else, and is always there if one of those names is taken by a
variable of your own.

## Usage

``` r
ss
```

## Format

A Python module (see
[`reticulate::import()`](https://rstudio.github.io/reticulate/reference/import.html)).

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
sim <- ss$Sim(ss$SIR(), stop = 100)
}
```
