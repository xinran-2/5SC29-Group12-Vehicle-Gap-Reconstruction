# Task division and handoffs

The five packages follow the supplied team division. Four owners are pending; no collaborator invitations have been sent.

| Slot / owner | Task | Brief | Handoff |
| --- | --- | --- | --- |
| 1 / pending | Preprocessing, regimes, poster | [Task 1](tasks/01_preprocessing.md) | Clean versioned trajectories to everyone; final poster integration |
| 2 / pending | Correlation, spectra, noise | [Task 2](tasks/02_correlation.md) | Correlations to 3B; Q/R assumptions to 3C |
| 3 / pending | LS/ML and evaluation | [Task 3A](tasks/03a_estimation.md) | Shared splits, gaps, scorer and baselines to 3B/3C |
| 4 / Xinran (`xinran-2`) | MA, AR/ARMA, Wiener | [Task 3B](tasks/03b_linear_filtering.md) | Standard predictions to 3A; selected figures to integrator |
| 5 / pending | Kalman and RTS | [Task 3C](tasks/03c_kalman.md) | Standard predictions to 3A; selected figures to integrator |

## Dependency order

1. Agree on coordinate, units, observation policy and interfaces.
2. Task 1 publishes cleaned trajectories and metadata. Verify the team's report of two vehicles sharing ID 12; vehicle ID alone must not join different physical trajectories.
3. Task 3A publishes shared split/gap manifests. Task 2 estimates statistics on permitted training data.
4. Tasks 3A/3B/3C implement predictors against the same interface.
5. Task 3A runs shared evaluation; method owners inspect successes and failures.
6. Every member writes their explanation and supplies selected figures. Task 1 integrates the poster; all five review the final notebook and rehearse questions.

## Decisions requiring team agreement

| Decision | Proposed starting point | Status |
| --- | --- | --- |
| Coordinate | One agreed longitudinal coordinate; lateral analysis optional | Verify |
| Units | SI: s, m, m/s, m/s^2; preserve conversions | Verify |
| Timing | Nominal 0.1 s; inspect actual intervals/discontinuities | Verify |
| Gap observations | Hide position, reported speed and acceleration together | Proposed |
| Comparison | Separate past-only prediction and two-sided reconstruction | Proposed |
| Split | Disjoint trajectory/time blocks; protect overlapping windows | Proposed |
| Gap lengths | Choose after checking eligible continuous segments | Pending |
| Practical tolerance | Justify before inspecting final test rankings | Pending |
| Main poster result | Choose from evidence, not a preferred algorithm | Pending |

Record agreed changes and ownership in a reviewed PR. See [interfaces](INTERFACES.md) and [evaluation](EVALUATION.md).
