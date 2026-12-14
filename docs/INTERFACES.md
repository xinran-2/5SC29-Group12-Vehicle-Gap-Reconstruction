# Proposed data and predictor interfaces

Confirm together before implementing algorithms. Field names are repository conventions, not claims about source columns.

## Clean trajectory table (Task 1)

| Field | Type / units | Meaning |
| --- | --- | --- |
| `trajectory_id` | string | Unique physical trajectory/session; not vehicle ID alone |
| `t_s` | double, s | Increasing time within one trajectory |
| `p_m` | double, m | Agreed position coordinate |
| `v_mps` | double, m/s | Observed/reported speed; record provenance |
| `a_mps2` | double, m/s^2 | Agreed acceleration; record derivation |
| `regime` | string/categorical | stop, slowing, accelerating, steady, unknown |
| `valid` | logical | Eligibility for analysis |

Keep source IDs/units, conversions, timing and artifact decisions in metadata. Never concatenate separate trajectories. Derivation, filtering and differentiation must respect split/gap boundaries: processing the complete unmasked signal can leak hidden observations.

Full-reference regime labels are retrospective evaluation annotations. Past-only predictors cannot use hidden future regime labels for model selection. Distinguish these labels from deployable past-only regime detection.

## Gap manifest (Task 3A)

One row per case: `case_id`, `trajectory_id`, `split`, `last_visible_index`, `n_hidden`, `regime`, `dt_s`, `observation_policy`, `data_version`. Preserve ordering, seed and sampling rules. Report `n_hidden` and `n_hidden*dt_s`; the time between the two visible boundary samples is `(n_hidden+1)*dt_s` for regular sampling.

## Predictor contract

```matlab
out = predict_method(context, query, model, cfg)
```

- `context.past`: permitted observations strictly before the first hidden sample.
- `context.future`: empty for `past_only`; permitted post-gap observations for `two_sided` only.
- `query.t_s`: G-by-1 hidden-sample times, with no measurements or true future regime labels.
- `model`: parameters fitted on permitted training data. Declare any per-case refit from pre-gap context.
- `cfg`: explicit settings and observation policy, without hidden measurements/test-selected parameters.

Return a scalar structure:

| Output | Meaning |
| --- | --- |
| `p_hat_m` | G-by-1 position forecast, minimum required output |
| `v_hat_mps` | Optional G-by-1 speed forecast |
| `a_hat_mps2` | Optional G-by-1 acceleration forecast |
| `method` | Stable method name |
| `information_set` | `past_only` or `two_sided` |
| `status` | `ok`, `insufficient_history`, `fit_failed`, etc. |
| `diagnostics` | Parameters, history window, warnings and timing |

Never silently drop failed cases. The evaluator alone receives withheld recorded references; predictors never receive the complete unmasked trajectory, full-data derivatives or test labels. Recorded references are not guaranteed noise-free physical truth.

## Numerical conventions

SI units, column vectors, explicit timestamps and an agreed integration convention. Comparable methods use the same permitted initial observations. Fit normalization/noise/correlation parameters on allowed training data or explicitly allowed past context only. Shared helper/interface changes require coordination and review.
