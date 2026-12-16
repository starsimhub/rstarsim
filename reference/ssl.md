# The Starsim library, as a Python module

Starsim's library of diseases and networks, as in Python's
`import starsim.library as ssl`: e.g. `ssl$Measles()` in R is
`ssl.Measles()` in Python. It is loaded the first time it is used.

## Usage

``` r
ssl
```

## Format

A Python module (see
[`reticulate::import()`](https://rstudio.github.io/reticulate/reference/import.html)).

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
sim <- Sim(ssl$Measles(), stop = days(100))
}
```
