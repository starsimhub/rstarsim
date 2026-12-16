skip_if_no_starsim <- function() {
  skip_if_not(starsim_available(), "Starsim is not installed")
}

test_that("A model runs, plots, and gives its results", {
  skip_if_no_starsim()

  states("S I R")
  sir <- Disease(
    infection = Transition(S, I, rate = 0.3 * I),
    recovery  = Transition(I, R, dur = 10)
  )
  sim <- Sim(sir, stop = 100, verbose = 0)
  sim$run()
  df <- as.data.frame(sim)
  expect_gt(max(df$sir_I), 1000) # The epidemic grows
  expect_equal(df$time[1:2], c(0, 1)) # Time is the first column
  expect_named(summary(sim)[1:3], c("sir.S", "sir.I", "sir.R"))

  pdf(NULL)
  on.exit(dev.off())
  expect_s3_class(plot(sim), "matplotlib.figure.Figure")

  msim <- parallel(sim$new(solver = "binomial"), n_runs = 20) # Counts given as R numbers
  s <- summary(msim)
  expect_equal(s$result[1:3], c("sir.S", "sir.I", "sir.R")) # The index is a column
  expect_true(all(s$low <= s$median & s$median <= s$high))
})

test_that("R values are passed as a Python user would type them", {
  skip_if_no_starsim()

  shares <- reticulate::py_to_r(reticulate::py_str(py_args(list("0" = 0.3, "65" = 0.7))))
  expect_equal(shares, "{0: 0.3, 65: 0.7}") # Numbers as names are numbers as keys
  expect_identical(py_args(list(a = NULL))$a, NULL) # NULL is None

  expect_s3_class(par(0.3, bounds = c(0.1, 1)), "starsim.internals.expressions.par")
  expect_equal(reticulate::py_str(peryear(2)), reticulate::py_str(ss$peryear(2L))) # Time and rates are exported
  expect_equal(months(as.Date("2025-03-01")), base::months(as.Date("2025-03-01"))) # ... as months() is R's for a date
  expect_equal(reticulate::py_str(months(2)), reticulate::py_str(ss$months(2L)))
  expect_equal(reticulate::py_str(by(age = c(0.8, 0.9))), reticulate::py_str(ss$by(age = c(0.8, 0.9)))) # by() is Starsim's ...
})

test_that("States are put in scope, and replace only states", {
  skip_if_no_starsim()

  local({
    states("S I R")
    expect_s3_class(I, "starsim.internals.transitions.State")
    states("S I R") # Run again
    R <- 5
    expect_error(states("S I R"), "would replace R")
    st <- states("S I R", envir = NULL)
    expect_named(st, c("S", "I", "R"))
  })
})

test_that("Scenarios, data, and fitting work from R", {
  skip_if_no_starsim()

  states("S I R")
  beta <- par(0.02, bounds = c(0.005, 0.1))
  infection <- Transition(S, I, rate = beta * I)
  sir <- Disease(
    infection = infection,
    recovery = Transition(I, R, dur = days(10)),
    cases = outcome(0.2 * infection),
    init_prev = 0.0001,
    stratify = list(age = list("0" = 0.3, "15" = 0.6, "65" = 0.1))
  )
  pars <- list(
    networks = contacts(ages = c(0, 15, 65), matrix = rbind(c(10, 6, 1), c(3, 8, 1), c(3, 6, 3))),
    total_pop = 1e6, start = "2025-01-01", stop = "2025-07-01", verbose = 0
  )
  vaccine <- vaccinate(efficacy = 0.9, who = sir$age >= 65, coverage = 0.8, when = "2025-02-01")
  masks <- modify(sir$pars$beta, multiply = 0.6, start = "2025-02-01")
  scenarios <- list("No intervention" = NULL, "Vaccine" = vaccine, "Masks" = masks)
  sims <- lapply(scenarios, function(iv) do.call(Sim, c(list(sir, interventions = iv), pars)))
  msim <- parallel(sims)
  s <- summary(msim)
  infections <- s$median[s$result == "sir_infection"]
  expect_equal(unique(s$scenario), names(scenarios))
  expect_true(all(infections[2:3] < infections[1])) # The interventions work

  truth <- do.call(Sim, c(list(sir, pars = list(beta = 0.025), rand_seed = 2), pars))
  truth$run()
  df <- as.data.frame(truth)
  expect_equal(df$time[1], as.Date("2025-01-01")) # Dates are Dates
  data <- truth$to_synthetic_data("cases", resample = "week")
  sim <- do.call(Sim, c(list(sir, data = data), pars))
  fit <- sim$fit(verbose = 0)
  expect_equal(fit$pars$beta, 0.025, tolerance = 0.05)
})

test_that("Methods and names work as in Python", {
  skip_if_no_starsim()

  # What is made is named after R's variables, as after Python's
  states("S I R")
  beta <- par(0.3)
  infection <- Transition(S, I, rate = beta * I)
  recovery <- Transition(I, R, dur = days(10))
  sir <- Disease(infection, recovery)
  expect_equal(names(sir$graph$transitions), c("infection", "recovery"))
  expect_true("beta" %in% names(sir$pars))

  # A method takes R values as the functions do, and returns R values
  sir$stratify(age = list("0" = 0.3, "15" = 0.7)) # Numbers as names give numbers as keys
  campaign <- vaccinate(ss$Vaccine(efficacy = 0.9), coverage = 0.5, when = list(10))
  sim <- Sim(sir, stop = 50, interventions = campaign, verbose = 0)
  sim$run()
  expect_s3_class(sim$equations(), "starsim.internals.display.Text")
  expect_output(print(sim$equations()), "dS/dt")
  expect_equal(sim$interventions[[0]]$name, "campaign") # By position, from 0, as in Python

  # The sims of a multisim, by position or as a list
  msim <- MultiSim(sim, n_runs = 2)
  msim$run()
  expect_equal(length(msim$sims), 2)
  expect_length(as.list(msim$sims), 2)
  expect_s3_class(msim$sims[[1]], "starsim.sim.Sim")

  # The library
  expect_s3_class(ssl$Measles(), "starsim.diseases.Disease")
})

test_that("A method that changes its object returns it invisibly", {
  skip_if_no_starsim()
  sir <- ss$SIR()
  expect_invisible(sir$stratify(age = list("0" = 0.3, "15" = 0.7)))
})

test_that("Arguments are checked without Python", {
  expect_error(states(c(1, 2)), "states' names")
  expect_error(install_starsim(envname = ""), "conda environment")
  expect_error(load_starsim(envname = 1), "conda environment")
  expect_identical(py_args(list(2, 2.5, c(0, 15))), list(2L, 2.5, c(0L, 15L))) # Whole numbers are integers
  expect_identical(py_args(Inf), Inf)
  pdf(NULL)
  on.exit(dev.off())
  expect_type(par("mar"), "double") # Graphical parameters are R's, not Starsim's
  expect_s3_class(by(warpbreaks[, 1:2], warpbreaks$tension, summary), "by") # ... unless given a function, as base::by() is
})

test_that("Sims that call an R function run one after another, rather than hang", {
  skip_if_no_starsim()
  states("S I R")
  mortality <- function(sim) perday(0.01) # Converted with its argument, which Starsim reads
  sir <- Disease(
    infection = Transition(S, I, rate = 0.3 * I),
    recovery  = Transition(I, R, dur = days(10)),
    death     = Transition(I, ss$dead, rate = mortality),
    init = list(I = 0.01)
  )
  expect_true(calls_r(list(Sim(sir))))
  expect_false(calls_r(list(Sim(ss$SIR()))))
  expect_message(msim <- parallel(Sim(sir, total_pop = 1000, stop = days(10), verbose = 0), n_runs = 2), "one after another")
  expect_s3_class(msim, "starsim.run.MultiSim")
})

test_that("A class of Starsim's can be defined in R", {
  skip_if_no_starsim()
  S <- "a variable named like an attribute" # Not used as a key, as reticulate::PyClass() would
  Growth <- Class("Growth", ss$Module,
    rate   = par(0.1),
    wealth = ss$FloatArr(default = 1),
    S      = 2,
    n      = 3, # Not taken as name, as R's partial matching would
    step = function(self, extra = 1) { # A default, left to R
      rich <- (self$wealth > 1.2)$uids # UIDs, kept as Starsim's
      self$wealth[] <- self$wealth * (1 + self$pars$rate * extra)
      self$wealth[rich] <- 1.2
    }
  )
  expect_equal(reticulate::py_to_r(Growth$S), 2)
  expect_equal(reticulate::py_to_r(Growth$n), 3)
  sim <- Sim(Growth(), n_agents = 10, stop = 3, verbose = 0) # Steps 0 to 3: 1.1, 1.21, then capped at 1.2, then 1.32
  sim$run()
  expect_equal(as.vector(reticulate::py_to_r(sim$people$growth$wealth$values)), rep(1.32, 10), tolerance = 1e-6) # Stored as float32
  expect_error(Class("Bad", ss$Module, function(self) NULL), "by name")
})

test_that("R's math functions work in rates, as NumPy's do in Python", {
  skip_if_no_starsim()
  states("S I R")
  x <- I$frac
  np <- reticulate::import("numpy")
  same <- function(r, py) expect_equal(reticulate::py_str(r), reticulate::py_str(py))
  same(sqrt(x), np$sqrt(x))
  same(abs(x), np$absolute(x))
  same(ceiling(x), np$ceil(x))
  same(atan(x), np$arctan(x))
  same(round(x, 2), x$round(2L))
  expect_error(min(x, 0.5), "np\\$minimum")
  expect_error(cumsum(x), "can't be used in a rate")
  sir <- Disease(
    infection = Transition(S, I, rate = np$minimum(2 * sqrt(I$frac) + floor(10 * I$frac) / 100, 0.4)),
    recovery  = Transition(I, R, dur = 10),
    init = list(I = 0.01) # Given, since a rate that isn't linear in I isn't taken as infection
  )
  sim <- Sim(sir, stop = 50, verbose = 0)
  sim$run()
  expect_gt(max(as.data.frame(sim)$sir_I), 1000)
})

test_that("A compiled sim returns its results as R values", {
  skip_if_no_starsim()
  skip_if_not(reticulate::py_module_available("jax"), "JAX is not installed")
  states("S I R")
  beta <- par(0.3)
  sim <- Sim(Disease(infection = Transition(S, I, rate = beta * I), recovery = Transition(I, R, dur = 10)), stop = 20, verbose = 0)
  run <- jit(sim, results = c("I", "infection"))
  one <- run(beta = 0.3)
  expect_named(one, c("I", "infection"))
  expect_length(one$I, 21)
  many <- run(beta = c(0.2, 0.3, 0.4))
  expect_equal(dim(many$I), c(3, 21))
  expect_equal(many$I[2, ], one$I)
})
