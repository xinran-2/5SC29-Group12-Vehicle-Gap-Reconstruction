# Task 3C — Kalman filtering and RTS smoothing

**Working branch:** `task/3c-kalman-smoothing`  
**Owner:** Pending

[Project overview on main](https://github.com/xinran-2/5SC29-Group12-Vehicle-Gap-Reconstruction/tree/main) · [Task checklist](docs/CURRENT_TASK.md) · [All task division](docs/TASK_DIVISION.md)

## Your responsibility

- Define the CV model, state ordering, sampling interval and position/speed observation model.
- Implement forward Kalman filtering and prediction through the hidden interval.
- Implement RTS with explicitly permitted post-gap observations; label it two-sided.
- Use justified Q/R from Task 2, consistent with units and process-noise discretization.
- Inspect innovations, covariance behavior and sensitivity to initialization/noise assumptions.

## Handoff and completion

Return standard predictions to 3A. No hidden measurement updates under complete dropout. Initial-state estimates use allowed observations. If speed stays available, define another policy. Compare forward KF/RTS on shared cases with their information sets marked. Explain Q/R and possible position/speed error correlations. Include difficult cases. Choose the poster main result from evidence across methods, not a predetermined winner. Study L9 and L8 information-set distinctions.

## Before coding

Read [interfaces](docs/INTERFACES.md), [evaluation](docs/EVALUATION.md), [collaboration](CONTRIBUTING.md) and [requirements](docs/REQUIREMENTS.md). Run `setup_project` in MATLAB. Put functions in `src/kalman/`. No algorithms or experimental results have been produced yet.

Use this task branch for development and reviewed PRs into `main`. Preserve the integration README on `main`; branch entry pages are not the final submitted analysis.
