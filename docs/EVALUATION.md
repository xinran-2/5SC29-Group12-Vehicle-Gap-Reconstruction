# Proposed shared evaluation protocol

Task 3A owns gap generation, splits, scoring and aggregation. Method owners supply predictions on the same cases.

## Information sets

- `past_only`: observations before the gap only. Under complete dropout, hidden position/speed/acceleration are all unavailable.
- `two_sided`: may additionally use permitted post-gap measurements. Interpolation and RTS belong here.

Label every comparison. Do not attribute a two-sided advantage entirely to the algorithm when it has more observations. If studying missing-position-only with speed still available, define a separate named observation policy and rerun comparable methods under it.

## Split before fitting

- Use independent trajectories or contiguous time blocks, separated enough to prevent overlapping history/target windows leaking across splits.
- Training fits coefficients/statistics/preprocessing; validation chooses windows/orders/regularization; test evaluates frozen choices.
- Use multiple gaps per eligible continuous segment. Never cross trajectory boundaries or actual sampling discontinuities.
- Evaluate regimes and transitions; do not make hidden regime annotations available to predictors.
- Choose lengths after checking available history/duration. Freeze seeds/manifests and report exclusions/failures.

## Metrics and result schema

For recorded references `p` and predictions `pHat`, define `e=pHat-p`:

- RMSE: `sqrt(mean(e.^2))`, in m.
- MAE: `mean(abs(e))`, in m.
- Signed endpoint error: `e(end)`; also absolute endpoint error.
- Runtime/status if measured consistently.

One row per method/case, including failures:

`case_id, trajectory_id, split, data_version, method, information_set, observation_policy, regime, n_hidden, gap_s, rmse_m, mae_m, endpoint_error_m, abs_endpoint_error_m, status, config_id, commit_id`

Aggregate by method, information set, policy, regime and length. Report counts and variation. Overlapping gaps are dependent; do not treat them as independent confidence-interval samples. Bias/variance decomposition needs a clearly defined repeated-case setup. No fabricated numbers or test-based parameter selection.

## Figures and research question

Include an example reconstruction marking hidden/visible intervals and error-versus-gap-length plots by regime. Show a difficult/failed example. Use common units, axes and labels.

To claim a maximum tolerable gap, agree and justify a practical position-error threshold before inspecting final test rankings. Without a defensible threshold, report error-growth curves instead of a universal maximum duration.
