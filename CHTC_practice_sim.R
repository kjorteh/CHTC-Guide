# CHTC R DEMO 
## KJORTE HARRA 
### October 2025

# in this hypothetical example, we want to see how much bias 
# compared to "true" population parameters are in a small sample size of 
# a simple Bayesian linear regression model (for demo purposes only)

library(brms, quietly = T)
library(dplyr, quietly = T)

#------------------------------------------------------
# Set development values for simulation parameters
#------------------------------------------------------

(args <- commandArgs(trailingOnly = TRUE))

extract_int_arg <- function(arg_string, arg_name, default) {
  res <- 
    arg_string %>%
    stringr::str_extract(paste(arg_name, "[0-9]+")) %>%
    stringr::str_sub(stringr::str_length(arg_name) + 2, -1) %>%
    as.integer()
  
  if (is.na(res)) res <- default
  res
}

arg_string <- paste(args, collapse = " ")

(rep <- extract_int_arg(arg_string, "-rep", 2L))

if(length(args)==0){
  print("No arguments supplied.")
}

arguments = commandArgs(trailingOnly=TRUE)

set.seed(05022000)
seed.number <- round(runif(1000,10000000, 99999999),0)
(my.seed <- seed.number[rep])
set.seed(my.seed)

options(mc.cores = 1)  
Sys.setenv(STAN_NUM_THREADS = 1) 
rstan::rstan_options(auto_write = TRUE) #this prevented errors when running multiple iterations (may not need this)

#------------------------------------------------------
# Data Generating Model
#------------------------------------------------------

# true paramaters
true_alpha <- 2
true_beta  <- 0.5
true_sigma <- 1
N <- 100

# simulate our data
set.seed(my.seed)
x <- rnorm(N, 0, 1)
set.seed(my.seed)
y <- true_alpha + true_beta * x + rnorm(N, 0, true_sigma)
df <- data.frame(x, y)

#------------------------------------------------------
# Model-fitting/estimation/testing functions
#------------------------------------------------------

# fit our model with our simulated data
fit <- brm( y ~ x, data = df, iter = 1000, chains = 2, seed = my.seed)

# extract our coefficients
est <- fixef(fit)[, "Estimate"]

# format into a data frame
results <- data.frame(alpha = est["Intercept"], beta = est["x"], row.names = NULL)

#--------------------------------------------------------
# Save results and details
#--------------------------------------------------------

session_info <- sessionInfo() #what R version/packages/etc. we're using
run_date <- date() #the date and time we ran the simulation


file_name <- paste("practice_sim_res_", rep, ".Rdata", sep = "") #naming our results file

save(session_info, 
     run_date,
     my.seed,
     results, 
     file = file_name) #specifying what information exactly we want to save
