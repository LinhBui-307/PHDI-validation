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
#install.packages("xlsx", dependencies = TRUE)
#library("xlsx")


valid <- read_sas(file.path(valid_dir, "valid_wlvs.sas7bdat"))
main <- read_sas(file.path(cohort_dir, "nhs1phd.sas7bdat"))

 
valid <- as.data.frame(valid)
#valid <-subset(valid, cohort==1)
main <- as.data.frame(main)


#create the consistent var
valid$phdi_drs <- valid$phdi_week

main$phdi_ffq2 <-main$phdo
main$calor_ffq <- main$teicon

main$actc2 <- main$actc_v2
main$actc3 <- main$actc_v3
main$actc4 <- main$actc_v4
main$actc5 <- main$actc_v5

covlist <- c("white", "bmib3cat2", "bmib3cat3","basehighbp", "basehightc", "dbfh", "mifh", "cafh",
             "marry", "lalone", "nsesz", #"phmsstatus2","phmsstatus3","phmsstatus4",
             "smkever","alc3cat2" ,"alc3cat3", 
             "actc4cat2", "actc4cat3","actc4cat4", #active", #"actc2", "actc3", "actc4",  "actc5", 
             "highbp", "hightc", 
             "mvit", "aspirin")

main <- main %>%
  select(id, interval, tdead, dead, agecon, covlist, phdi_ffq2, calor_ffq)

cycle_map <- ceiling(seq_len(max(main$interval)) / 2)
main$ffq_cycle <- cycle_map[main$interval]

main <- main %>%
  arrange(id, interval) %>%
  group_by(id) %>%
  mutate(
    cycle_start = !duplicated(ffq_cycle),                        # first interval of each cycle
    ffq_new     = cycle_start &
      (row_number() == 1 | phdi_ffq2 != lag(phdi_ffq2))  # new score this cycle
  ) %>%
  ungroup()

# Cumulative average over returned FFQ cycles
cum_by_cycle <- function(dat, idvar, phdi, calor) {
  dat %>%
    arrange(.data[[idvar]], interval) %>%
    group_by(.data[[idvar]]) %>%
    mutate(
      n_cycle       = cumsum(ffq_new),          # number of returned FFQs so far
      cum_phdi_ffq2 = cumsum(ifelse(ffq_new, .data[[phdi]],  0)) / n_cycle,
      cum_calor_ffq = cumsum(ifelse(ffq_new, .data[[calor]], 0)) / n_cycle
    ) %>%
    ungroup()
}

#Uncorrected
main_uc <- cum_by_cycle(main, "id", "phdi_ffq2", "calor_ffq")

uncorrected <- coxph(Surv(tdead, dead)~cum_phdi_ffq2+cum_calor_ffq+white+bmib3cat2+bmib3cat3+basehighbp+basehightc+dbfh+mifh+cafh+
                       marry+lalone+nsesz+ #phmsstatus2 +phmsstatus3+ phmsstatus4+
                       smkever+alc3cat2+alc3cat3+ 
                       actc4cat2+ actc4cat3+ actc4cat4+ #active+ #actc2+actc3+actc4+actc5+  
                       highbp+hightc+ 
                       mvit+aspirin+strata(agecon)+strata(interval), 
                     id = id, ties=c("efron"), data = main_uc)
summary(uncorrected)

#Sampling macro
getsamp <- function(datin){
  ids <- unique(datin$id)
  roster <- tibble(id = sample(ids, length(ids), replace = TRUE),
                   bootid = seq_along(ids))   # new label for each draw
  inner_join(roster, datin, by = "id", relationship = "many-to-many")
}

#Macro to compute CI and p-value
calCI<-function(Est,SE,alpha=0.05,lowbound=NULL,highbound=NULL){
  level<-1-alpha/2
  low<-Est-qnorm(level)*SE
  if (!missing(lowbound)) low<-ifelse(low<lowbound,lowbound,low)
  high<-Est+qnorm(level)*SE
  if (!missing(highbound)) high<-ifelse(high>highbound,highbound,high)
  pvalue<-2*(1-pnorm(abs(Est/SE)))
  return(list(Est=Est,low=low,high=high,pvalue=pvalue))
}


### Bootstrap procedure - uses 100 iterations ###  
main_exp <- c("phdi_ffq2", "calor_ffq")
f_val  <- reformulate(c(main_exp, covlist), response = quote(cbind(phdi_drs, calor_drs)))
f_main <- reformulate(c(main_exp, covlist))

bootn <- 100

set.seed(4903)
# set up output datasets
bootest <- matrix(NA, bootn, length(main_exp)+length(covlist))
for (k in 1:bootn) {

  val.boot <- getsamp(valid)
  main.boot <- getsamp(main)

  main.boot$c_phdi_ffq2  <- NA_real_
  main.boot$c_calor_ffq <- NA_real_
  
  fit <- lm(f_val, data = val.boot)
  B   <- coef(fit)
  
  X <- model.matrix(f_main, data = main.boot)
  M <- X %*% B

  main.boot$c_phdi_ffq2  <- M[, "phdi_drs"]
  main.boot$c_calor_ffq <- M[, "calor_drs"]

  ## Cumulative averages of the CALIBRATED exposures
  main.boot <- cum_by_cycle(main.boot, "bootid", "c_phdi_ffq2", "c_calor_ffq")

  modfit <- coxph(Surv(tdead, dead)~cum_phdi_ffq2+cum_calor_ffq+white+bmib3cat2+bmib3cat3+basehighbp+basehightc+dbfh+mifh+cafh+
                    marry+lalone+nsesz+ #phmsstatus2 +phmsstatus3+ phmsstatus4+
                    smkever+alc3cat2+alc3cat3+ 
                    actc4cat2+ actc4cat3+ actc4cat4+ #active+ #actc2+actc3+actc4+actc5+  
                    highbp+hightc+ 
                    mvit+aspirin+strata(agecon)+strata(interval), 
                  id = id, ties=c("efron"), data = main.boot)
  bootest[k,] <- modfit$coefficients
}

#Point estimate
mainest <- matrix(NA, length(main_exp)+length(covlist), 1)
main$c_phdi_ffq2  <- NA_real_
main$c_calor_ffq <- NA_real_

fit <- lm(f_val, data = valid)
B   <- coef(fit)

X <- model.matrix(f_main, data = main)
M <- X %*% B

main$c_phdi_ffq2  <- M[, "phdi_drs"]
main$c_calor_ffq <- M[, "calor_drs"]

## Proper cumulative averages of the CALIBRATED exposures
main_c <- cum_by_cycle(main, "id", "c_phdi_ffq2", "c_calor_ffq")

modfit <- coxph(Surv(tdead, dead)~cum_phdi_ffq2+cum_calor_ffq+white+bmib3cat2+bmib3cat3+basehighbp+basehightc+dbfh+mifh+cafh+
                  marry+lalone+nsesz+ #phmsstatus2 +phmsstatus3+ phmsstatus4+
                  smkever+alc3cat2+alc3cat3+ 
                  actc4cat2+ actc4cat3+ actc4cat4+ #active+ #actc2+actc3+actc4+actc5+  
                  highbp+hightc+ 
                  mvit+aspirin+strata(agecon)+strata(interval), 
                id = id, ties=c("efron"), data = main_c)
mainest[,1] <- modfit$coefficients


#Combine
fmt_ci <- function(est, low, high, digits = 2) {
  fmt <- paste0("%.", digits, "f (%.", digits, "f, %.", digits, "f)")
  sprintf(fmt, est, low, high)
}

s <- c(20, 24)                               # multiplier relative to the PHDI/20 scale
j <- match("cum_phdi_ffq2", names(coef(modfit)))    # position of PHDI in bootest and mainest

# Uncorrected: log HR and model-based SE
uc_est <- s * coef(uncorrected)[["cum_phdi_ffq2"]]
uc_se  <- s * sqrt(vcov(uncorrected)["cum_phdi_ffq2", "cum_phdi_ffq2"])
uc_ci  <- calCI(uc_est, uc_se)

# Corrected: log HR from the full data, SE from the bootstrap
c_est <- s * mainest[j, 1]
c_se  <- s * sqrt(sum((bootest[, j] - mean(bootest[, j]))^2) / (bootn - 1))
c_ci  <- calCI(c_est, c_se)

results <- data.frame(
  increment   = paste("PHDI per", s),
  cases       = uncorrected$nevent,
  uncorr_est  = uc_est,
  uncorr_se   = uc_se,
  uncorr_ci   = fmt_ci(exp(uc_est), exp(uc_ci$low), exp(uc_ci$high)),
  uncorr_pval = uc_ci$pvalue,
  corr_est    = c_est,
  corr_se     = c_se,
  corr_ci     = fmt_ci(exp(c_est), exp(c_ci$low), exp(c_ci$high)),
  corr_pval   = c_ci$pvalue
)

print(results)
write.csv(results, file.path(out_dir, "nhs1_phdi_mort.csv"), row.names = FALSE)

