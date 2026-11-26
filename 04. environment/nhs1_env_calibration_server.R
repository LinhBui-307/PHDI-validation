## ---- Paths: edit before running ------------------------------------------
valid_dir  <- "PATH/TO/VALIDATION_DATA"  # valid_mlvs / valid_wlvs (from *_val_for_boot.sas)
cohort_dir <- "PATH/TO/COHORT_DATA"      # hpphd, nhs1phd, nhs2phd, *_env datasets
out_dir    <- "PATH/TO/OUTPUT"           # calibration results (csv)
## ---------------------------------------------------------------------------
library(haven)
library(tidyverse)
library(dplyr)
library(VGAM)
library(survival)
library(broom)
#install.packages("xlsx", dependencies = TRUE)
#library("xlsx")


valid <- read_sas(file.path(valid_dir, "valid_wlvs.sas7bdat"))
main <- read_sas(file.path(cohort_dir, "nhs1_env.sas7bdat"))


valid <- as.data.frame(valid)
#valid <-subset(valid, cohort==1)
main <- as.data.frame(main)


#create the consistent var
valid$phdi_drs <- valid$phdi_week

main$phdi_ffq2 <-main$phd_10
main$calor_ffq <- main$calor10n

main <- main %>%
  select(id, total_ghg_std, total_nr_std, total_land_std, total_bw_std, phdi_ffq2, calor_ffq)

uncorrected_ghg <- lm(total_ghg_std ~ phdi_ffq2  + calor_ffq, data = main)
uncorrected_nr <- lm(total_nr_std ~ phdi_ffq2  + calor_ffq, data = main)
uncorrected_land <- lm(total_land_std ~ phdi_ffq2  + calor_ffq, data = main)
uncorrected_bw <- lm(total_bw_std ~ phdi_ffq2  + calor_ffq, data = main)

### Bootstrap procedure - uses 100 iterations ###  
main_exp <- c("phdi_ffq2", "calor_ffq")
f_val  <- reformulate(c(main_exp), response = quote(cbind(phdi_drs, calor_drs)))
f_main <- reformulate(c(main_exp))

bootn <- 100

set.seed(4903)
# set up output datasets
bootest <- matrix(NA, bootn, 4)
for (k in 1:bootn) {
  
  val.boot <- valid[sample(nrow(valid), replace = TRUE), ]
  main.boot <- main[sample(nrow(main), replace = TRUE), ]
  
  main.boot$c_phdi_ffq2  <- NA_real_
  main.boot$c_calor_ffq <- NA_real_
  
  fit <- lm(f_val, data = val.boot)
  B   <- coef(fit)
  
  X <- model.matrix(f_main, data = main.boot)
  M <- X %*% B
  
  main.boot$c_phdi_ffq2  <- M[, "phdi_drs"]
  main.boot$c_calor_ffq <- M[, "calor_drs"]
  
  modfit_ghg <- lm(total_ghg_std ~ c_phdi_ffq2  + c_calor_ffq, data = main.boot)
  modfit_nr <- lm(total_nr_std ~ c_phdi_ffq2  + c_calor_ffq, data = main.boot)
  modfit_land <- lm(total_land_std ~ c_phdi_ffq2  + c_calor_ffq, data = main.boot)
  modfit_bw <- lm(total_bw_std ~ c_phdi_ffq2  + c_calor_ffq, data = main.boot)
  bootest[k,1] <- modfit_ghg$coefficients["c_phdi_ffq2"]
  bootest[k,2] <- modfit_nr$coefficients["c_phdi_ffq2"]
  bootest[k,3] <- modfit_land$coefficients["c_phdi_ffq2"]
  bootest[k,4] <- modfit_bw$coefficients["c_phdi_ffq2"]
}

#Point estimate
mainest <- matrix(NA, 4, 1)
main$c_phdi_ffq2  <- NA_real_
main$c_calor_ffq <- NA_real_

fit <- lm(f_val, data = valid)
B   <- coef(fit)

X <- model.matrix(f_main, data = main)
M <- X %*% B

main$c_phdi_ffq2  <- M[, "phdi_drs"]
main$c_calor_ffq <- M[, "calor_drs"]

modfit_ghg <- lm(total_ghg_std ~ c_phdi_ffq2  + c_calor_ffq, data = main)
modfit_nr <- lm(total_nr_std ~ c_phdi_ffq2  + c_calor_ffq, data = main)
modfit_land <- lm(total_land_std ~ c_phdi_ffq2  + c_calor_ffq, data = main)
modfit_bw <- lm(total_bw_std ~ c_phdi_ffq2  + c_calor_ffq, data = main)
mainest[1,1] <- modfit_ghg$coefficients["c_phdi_ffq2"]
mainest[2,1] <- modfit_nr$coefficients["c_phdi_ffq2"]
mainest[3,1] <- modfit_land$coefficients["c_phdi_ffq2"]
mainest[4,1] <- modfit_bw$coefficients["c_phdi_ffq2"]


### Output table ###
outcomes    <- c("total_ghg_std", "total_nr_std", "total_land_std", "total_bw_std")
uncorr_fits <- list(uncorrected_ghg, uncorrected_nr, uncorrected_land, uncorrected_bw)

# Formats "estimate (low, high)"; change digits for more or fewer decimals
fmt_ci <- function(est, low, high, digits = 2) {
  fmt <- paste0("%.", digits, "f (%.", digits, "f, %.", digits, "f)")
  sprintf(fmt, est, low, high)
}

# Uncorrected: estimate, SE and 95% CI straight from lm
uncorr_est  <- sapply(uncorr_fits, function(f) coef(f)[["phdi_ffq2"]])
uncorr_se   <- sapply(uncorr_fits, function(f) coef(summary(f))["phdi_ffq2", "Std. Error"])
uncorr_low  <- sapply(uncorr_fits, function(f) confint(f)["phdi_ffq2", 1])
uncorr_high <- sapply(uncorr_fits, function(f) confint(f)["phdi_ffq2", 2])

# Corrected: point estimate from the full data, SE from the bootstrap
corr_est  <- mainest[, 1]
corr_se   <- apply(bootest, 2, function(x) sqrt(sum((x - mean(x))^2) / (bootn - 1)))
z         <- qnorm(0.975)
corr_low  <- corr_est - z * corr_se
corr_high <- corr_est + z * corr_se

### Q5 vs Q1 percent difference ###
# Quintiles of FFQ PHDI in the main study
main$phdi_q <- ntile(main$phdi_ffq2, 5)

# Increment for the Q5 vs Q1 contrast: difference in median PHDI between Q5 and Q1,
# rounded to a whole number so the row label ("PHDI per X") matches the estimate
q_med <- tapply(main$phdi_ffq2, main$phdi_q, median)
q_inc <- round(q_med[["5"]] - q_med[["1"]])
cat("Median PHDI, Q5 minus Q1:", q_med[["5"]] - q_med[["1"]], "-> using", q_inc, "points\n")

# Denominator: mean of each outcome among Q1 participants in the analytic sample.
# The same denominator is used for the uncorrected and corrected estimates.
q1_mean <- sapply(outcomes, function(y) {
  keep <- main$phdi_q == 1 & complete.cases(main[, c(y, "phdi_ffq2", "calor_ffq")])
  mean(main[[y]][keep])
}, USE.NAMES = FALSE)
print(data.frame(outcome = outcomes, q1_mean = q1_mean))

# Approximate % difference = (beta * increment) / Q1 mean * 100
fmt_pct <- function(x) sprintf("%.0f%%", x)

# One block of 4 rows (one per outcome) for a given increment;
# pct = TRUE adds the Q5 vs Q1 percent difference columns
make_rows <- function(s, pct = FALSE) {
  data.frame(
    increment  = paste("PHDI per", s),
    outcome    = outcomes,
    uncorr_est = s * uncorr_est,
    uncorr_se  = s * uncorr_se,
    uncorr_ci  = fmt_ci(s * uncorr_est, s * uncorr_low, s * uncorr_high),
    uncorr_pct = if (pct) fmt_pct(100 * s * uncorr_est / q1_mean) else "",
    corr_est   = s * corr_est,
    corr_se    = s * corr_se,
    corr_ci    = fmt_ci(s * corr_est, s * corr_low, s * corr_high),
    corr_pct   = if (pct) fmt_pct(100 * s * corr_est / q1_mean) else ""
  )
}

results <- rbind(make_rows(20), make_rows(34, pct = TRUE))

print(results)
write.csv(results, file.path(out_dir, "nhs1_phdi_env.csv"), row.names = FALSE)

