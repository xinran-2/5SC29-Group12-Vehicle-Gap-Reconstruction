# Task 2 — Correlation, spectra and noise assumptions

**Working branch:** `task/2-correlation-spectra`  
**Owner:** Pending

[Project overview on main](https://github.com/xinran-2/5SC29-Group12-Vehicle-Gap-Reconstruction/tree/main) · [Task checklist](docs/CURRENT_TASK.md) · [All task division](docs/TASK_DIVISION.md)

## Your responsibility

- Compare position increments and reported `v_Vel`, checking alignment, cross-correlation and residuals. Explain which physically comparable signals are correlated; raw trending position versus speed can mislead.
- Estimate acceleration ACF and PSD per regime; record mean removal, finite-record effects and non-stationarity.
- Supply permitted-training-data correlations to 3B and justified Q/R estimates or ranges to 3C.

## Handoff and completion

Deliver reproducible functions/notebook, ACF/PSD and consistency figures, settings and training-data provenance. Discuss differentiation artifacts and uncertainty. Do not automatically equate acceleration variance with the entire Q matrix: state the process model/discretization. Position/speed errors may be correlated; justify any diagonal R. Study L3/L10; coordinate with L4–L5/L9.

## Before coding

Read [interfaces](docs/INTERFACES.md), [evaluation](docs/EVALUATION.md), [collaboration](CONTRIBUTING.md) and [requirements](docs/REQUIREMENTS.md). Run `setup_project` in MATLAB. Put functions in `src/correlation/`. No algorithms or experimental results have been produced yet.

Use this task branch for development and reviewed PRs into `main`. Preserve the integration README on `main`; branch entry pages are not the final submitted analysis.
