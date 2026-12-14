# Task 3A — LS/ML, baselines and shared evaluation

**Working branch:** `task/3a-ls-ml-evaluation`  
**Owner:** Pending

[Project overview on main](https://github.com/xinran-2/5SC29-Group12-Vehicle-Gap-Reconstruction/tree/main) · [Task checklist](docs/CURRENT_TASK.md) · [All task division](docs/TASK_DIVISION.md)

## Your responsibility

- Estimate pre-gap velocity by LS; implement CV/CA position extrapolation.
- Explain LS/ML equivalence only under the relevant Gaussian/covariance assumptions.
- Implement linear interpolation as a two-sided baseline.
- Discuss bias/variance using an explicitly defined repeated-case setup.
- Own shared splits, gap manifests, scoring, aggregation and comparison figures.

## Handoff and completion

Take clean trajectories from Task 1. Publish frozen validation/test cases and the common predictor/result interfaces to 3B/3C. Protect hidden references and test data. Report counts, short-history exclusions and method failures. Keep two-sided methods distinct from past-only prediction. Record configuration, data version and commit. Study L6–L7 and the shared evaluation document.

## Before coding

Read [interfaces](docs/INTERFACES.md), [evaluation](docs/EVALUATION.md), [collaboration](CONTRIBUTING.md) and [requirements](docs/REQUIREMENTS.md). Run `setup_project` in MATLAB. Put functions in `src/estimation/`, `src/evaluation/`. No algorithms or experimental results have been produced yet.

Use this task branch for development and reviewed PRs into `main`. Preserve the integration README on `main`; branch entry pages are not the final submitted analysis.
