# Current task: 3A — LS/ML, baselines and shared evaluation

Branch: `task/3a-ls-ml-evaluation`  
Owner: Pending

Code ownership: `src/estimation/`, `src/evaluation/`.

Detailed brief: [3A — LS/ML, baselines and shared evaluation](tasks/03a_estimation.md).

## Work checklist

- [ ] Confirm shared data and predictor interfaces.
- [ ] Obtain permitted training data and frozen evaluation cases.
- [ ] Implement and validate the assigned methods.
- [ ] Record configuration, limitations and result provenance.
- [ ] Supply standard outputs and personally written explanations.
- [ ] Open a reviewed PR into `main`.

## Task content

- Estimate pre-gap velocity by LS; implement CV/CA position extrapolation.
- Explain LS/ML equivalence only under the relevant Gaussian/covariance assumptions.
- Implement linear interpolation as a two-sided baseline.
- Discuss bias/variance using an explicitly defined repeated-case setup.
- Own shared splits, gap manifests, scoring, aggregation and comparison figures.

## Handoff and completion

Take clean trajectories from Task 1. Publish frozen validation/test cases and the common predictor/result interfaces to 3B/3C. Protect hidden references and test data. Report counts, short-history exclusions and method failures. Keep two-sided methods distinct from past-only prediction. Record configuration, data version and commit. Study L6–L7 and the shared evaluation document.
