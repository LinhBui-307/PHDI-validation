# Reproducibility and validity of the Planetary Health Diet Index (PHDI) derived from food-frequency questionnaires

Analysis code for:

> Bui LP, Yue Y, Pham TT, Sun Q, Hu FB, Lee KH, Willett WC, Gu X. *Reproducibility and validity of Planetary Health Diet Index derived from food-frequency questionnaires.* (submitted)

The code evaluates the reproducibility and validity of the FFQ-derived PHDI in the Men's and Women's Lifestyle Validation Studies (MLVS, WLVS), using two weighed 7-day dietary records (7DDRs) and plasma biomarkers. It then applies regression calibration to PHDI–mortality and PHDI–environmental-impact associations in the Nurses' Health Study (NHS), NHSII and the Health Professionals Follow-up Study (HPFS).

## Data availability

**No data are included in this repository.** Data from the NHS, NHSII, HPFS, MLVS and WLVS cannot be shared publicly because of participant confidentiality. Researchers can request access by following the procedures at https://www.nurseshealthstudy.org/researchers and https://sites.sph.harvard.edu/hpfs/for-collaborators/.


## Software

- SAS 9.4 (SAS Institute)
- R 4.5.1 with `haven`, `tidyverse`, `dplyr`, `VGAM` and `survival`

## Programs

Programs prefixed `mlvs_` (men) and `wlvs_` (women) are parallel versions of the same analysis.

| Step | Program | Purpose |
|---|---|---|
| 1 | `*_7ddr_to_ffq.sas` | Split mixed dishes in the 7DDRs into components and map 7DDR food codes to FFQ food items |
| 2 | `*_phdi_7ddr.sas` | Score the PHDI (and comparison diet scores) from the 7DDRs |
| 2 | `*_phdi_ffq1.sas`, `*_phdi_ffq2.sas` | Score the PHDI from the baseline (FFQ1) and 1-year (FFQ2) questionnaires |
| 3 | `*_clean.sas` | Build the analytic dataset: exclusions, covariates and biomarkers (calls step 2; `hpfs_nses.sas` adds neighbourhood SES for men) |
| 4 | `*_table1.sas` | Participant characteristics by PHDI quartile (Table 1) |
| 4 | `*_analysis.sas` | Means, reproducibility (rank ICC), validity (Spearman correlations, deattenuated) and calibration coefficients (Tables 2–4) |
| 4 | `*_biomarker.sas` | Correlations between the PHDI and plasma biomarkers (Table 5) |
| 5 | `*_val_for_boot.sas` | Export validation datasets for bootstrapped regression calibration |
| 5 | `nhs1phd_mort_clean.sas` | Build the NHS cohort dataset for the mortality analysis |
| 5 | `hpphd_environment.sas`, `nhs1phd_environment.sas`, `nhs2phd_environment.sas` | Diet-related environmental impacts (GHG emissions, cropland, nitrogen, irrigation water) in each cohort |
| 6 | `mlvs_calibration_server.R` (HPFS), `nhs1_calibration_server.R`, `nhs2_calibration_server.R` | Uncalibrated vs calibrated PHDI–mortality hazard ratios (Cox models, 100 bootstrap samples) |
| 6 | `*_env_calibration_server.R` | Uncalibrated vs calibrated PHDI–environmental-impact associations |
| 7 | `meta.sas` | Inverse-variance-weighted meta-analysis across cohorts (Table 6) |

## External macros (not included)

The programs call SAS macros maintained by the Channing Division of Network Medicine and colleagues. These macros are not redistributed here:

- Channing `sasautos` library, including `caladj`, `icc9` and `nses8818`
- `pairwise` and `wsibmean` (B. Rosner): rank intraclass correlations and within-/between-person variance
- `deatten` macro: deattenuation of correlations for within-person variation

## Contact

Linh P. Bui. For questions about this code, please open an issue in this repository.

