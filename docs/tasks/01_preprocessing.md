# Task 1 — Data preprocessing, regimes and poster integration

Branch: `task/1-data-preprocessing`  
Owner: Pending  
Code: `src/preprocessing/`

- Sort records by verified trajectory/session and time; investigate and split the two vehicles reportedly sharing ID 12.
- Check timing, duplicates, discontinuities, missing values, units and artifacts; preserve a cleaning log.
- Segment stop/slowing/accelerating/steady with explicit thresholds/durations, retaining unknown/transition labels.
- Provide regime statistics and discuss non-stationarity (L2–L3).
- Integrate the poster after reviewed contributions from everyone.

## Handoff and completion

Publish reproducible clean trajectories, data dictionary, source/conversion metadata, artifact log and regime definitions. Everyone must reproduce the same dataset. Task 2 receives signal provenance; 3A receives eligible segments. Retrospective labels are not online predictor inputs. Cleaning must not leak hidden samples. All members review the final poster.
