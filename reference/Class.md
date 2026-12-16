# Define a class of Starsim's in R

Makes a Python class from R, as `class Wealth(ss.Module):` does in
Python: a module, disease, intervention, analyzer, connector, or network
written as code, with its parameters, states and methods. Methods are R
functions whose first argument is the object (`self`); they are given
their arguments as Starsim's objects, so what they compute stays
Starsim's, as in Python (e.g. UIDs stay UIDs), and
[`reticulate::py_to_r()`](https://rstudio.github.io/reticulate/reference/r-py-conversion.html)
gives an R value. Starsim's arrays and results are indexed and assigned
to with `[` and `[<-` as in Python: an array by UIDs or a mask, a result
by the step (`self$ti`, which counts from 0, as Python does); `x[]` is
the whole of either. A method of the class it inherits from is called as
`ss$Module$init_results(self)` (Python's `super()`).

## Usage

``` r
Class(...)
```

## Arguments

- ...:

  First, the name of the class (a string), and the class it inherits
  from, e.g. `ss$Module` or `ss$Disease` (or a list of them), unnamed or
  as `name =` and `inherit =`; then its attributes and methods, by name:
  parameters
  ([`par()`](https://r.starsim.org/reference/starsim-functions.md)),
  states (e.g. `ss$FloatArr()`), other values, and methods (R
  functions).

## Value

The class, a Python class: call it to make a module (`Wealth()`).

## Details

Starsim's worker processes can't run R, so sims with a class defined in
R are run one after another in this R session by
[`parallel()`](https://r.starsim.org/reference/starsim-functions.md).

## See also

[`starsim-functions`](https://r.starsim.org/reference/starsim-functions.md)

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
Wealth <- Class("Wealth", ss$Module,
  wealth = ss$FloatArr(default = 1),
  step = function(self) {
    self$wealth[] <- self$wealth * 1.01 # Everyone's wealth grows by 1% a step
  }
)
sim <- Sim(Wealth(), n_agents = 100, stop = 10)
sim$run()
}
```
