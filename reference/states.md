# Make states

Makes a Starsim state for each name, and puts it in scope under that
name, as `S, I, R = ss.states('S I R')` does in Python.

## Usage

``` r
states(names, ..., envir = parent.frame())
```

## Arguments

- names:

  Character. The states' names, in one string (`"S I R"`) or several
  (`c("S", "I", "R")`).

- ...:

  Passed to each state, e.g. `people = FALSE` for counts that are not
  people (as for mosquitoes).

- envir:

  The environment to put them in: by default, where `states()` is
  called; `NULL` to only return them.

## Value

The states, invisibly, as a named list.

## See also

[`starsim-functions`](https://r.starsim.org/reference/starsim-functions.md)

## Examples

``` r
if (FALSE) { # starsim::starsim_available()
states("S I R") # Now S, I and R are states
sir <- Disease(
  infection = Transition(S, I, rate = 0.3 * I),
  recovery  = Transition(I, R, dur = 10)
)
}
```
