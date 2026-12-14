# Task 1 — Data preprocessing, regimes and poster integration

**Working branch:** `task/1-data-preprocessing`  
**Owner:** Pending

[Project overview on main](https://github.com/xinran-2/5SC29-Group12-Vehicle-Gap-Reconstruction/tree/main) · [Task checklist](docs/CURRENT_TASK.md) · [All task division](docs/TASK_DIVISION.md)

## Your responsibility

- Sort records by verified trajectory/session and time; investigate and split the two vehicles reportedly sharing ID 12.
- Check timing, duplicates, discontinuities, missing values, units and artifacts; preserve a cleaning log.
- Segment stop/slowing/accelerating/steady with explicit thresholds/durations, retaining unknown/transition labels.
- Provide regime statistics and discuss non-stationarity (L2–L3).
- Integrate the poster after reviewed contributions from everyone.

## Handoff and completion

Publish reproducible clean trajectories, data dictionary, source/conversion metadata, artifact log and regime definitions. Everyone must reproduce the same dataset. Task 2 receives signal provenance; 3A receives eligible segments. Retrospective labels are not online predictor inputs. Cleaning must not leak hidden samples. All members review the final poster.

## Before coding

Read [interfaces](docs/INTERFACES.md), [evaluation](docs/EVALUATION.md), [collaboration](CONTRIBUTING.md) and [requirements](docs/REQUIREMENTS.md). Run `setup_project` in MATLAB. Put functions in `src/preprocessing/`. No algorithms or experimental results have been produced yet.

Use this task branch for development and reviewed PRs into `main`. Preserve the integration README on `main`; branch entry pages are not the final submitted analysis.
