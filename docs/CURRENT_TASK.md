# Current task: 2 — Correlation, spectra and noise assumptions

Branch: `task/2-correlation-spectra`  
Owner: Pending

Code ownership: `src/correlation/`.

Detailed brief: [2 — Correlation, spectra and noise assumptions](tasks/02_correlation.md).

## Work checklist

- [ ] Confirm shared data and predictor interfaces.
- [ ] Obtain permitted training data and frozen evaluation cases.
- [ ] Implement and validate the assigned methods.
- [ ] Record configuration, limitations and result provenance.
- [ ] Supply standard outputs and personally written explanations.
- [ ] Open a reviewed PR into `main`.

## Task content

- Compare position increments and reported `v_Vel`, checking alignment, cross-correlation and residuals. Explain which physically comparable signals are correlated; raw trending position versus speed can mislead.
- Estimate acceleration ACF and PSD per regime; record mean removal, finite-record effects and non-stationarity.
- Supply permitted-training-data correlations to 3B and justified Q/R estimates or ranges to 3C.

## Handoff and completion

Deliver reproducible functions/notebook, ACF/PSD and consistency figures, settings and training-data provenance. Discuss differentiation artifacts and uncertainty. Do not automatically equate acceleration variance with the entire Q matrix: state the process model/discretization. Position/speed errors may be correlated; justify any diagonal R. Study L3/L10; coordinate with L4–L5/L9.
