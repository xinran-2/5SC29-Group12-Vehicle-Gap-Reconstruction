# Current task: 3B — Linear filtering, AR/ARMA and Wiener prediction

Branch: `task/3b-linear-arma-wiener`  
Owner: Xinran (`xinran-2`)

Code ownership: `src/linear_filtering/`.

Detailed brief: [3B — Linear filtering, AR/ARMA and Wiener prediction](tasks/03b_linear_filtering.md).

## Work checklist

- [ ] Confirm shared data and predictor interfaces.
- [ ] Obtain permitted training data and frozen evaluation cases.
- [ ] Implement and validate the assigned methods.
- [ ] Record configuration, limitations and result provenance.
- [ ] Supply standard outputs and personally written explanations.
- [ ] Open a reviewed PR into `main`.

## Task content

## Implementation order

1. **MA velocity + CV forecast:** causal trailing-window filtering before the gap, followed by constant-velocity position extrapolation. Choose windows on validation data.
2. **AR acceleration forecast:** model locally centered acceleration; start with low orders, forecast the whole gap and integrate to speed/position.
3. **ARMA extension:** compare a low-order ARMA with AR; retain pre-gap residual/state information and use zero conditional mean for future innovations.
4. **Finite-history Wiener predictor:** estimate covariance/cross-covariance on training data, solve linear MSE prediction equations by horizon and integrate acceleration forecasts. Distinguish finite FIR implementation from infinite-history theory.
5. Return positions to the common scorer and analyze errors by regime/gap length.

## Learning map

- [L3](https://canvas.tue.nl/courses/36731/modules/items/797311): WSS, covariance, white noise.
- [L4–L5 solved slides](https://canvas.tue.nl/courses/36731/modules/items/797312): printed slides 4–8 (linear filtering), 9–16 (factorization/whitening), 17–18 and 21–22 (ARMA), 19–20 (non-stationarity).
- [L8 optimal filtering](https://canvas.tue.nl/courses/36731/modules/items/801276): MSE, prediction/FIR, causal/non-causal Wiener; printed slides 12–17 cover Wiener and recap. Internally labeled Lecture 7.
- [Linear exercises](https://canvas.tue.nl/courses/36731/modules/items/772434): Example 4, then 1.
- [Optimal exercises](https://canvas.tue.nl/courses/36731/modules/items/772453): Example 2(b) and 4; 2(c)(d) for information sets.
- Supplement: L6–L7 for fitting, L10 for finite-sample correlations. Printed slide numbers differ from PDF build pages.

## MATLAB implementation notes

Use `movmean(vPast,[M-1 0])` for a causal mean. Never filter/differentiate complete unmasked data before gap creation. Distinguish moving-average filtering from the MA noise component of ARMA.

AR fitting can use explicit regressors and matrix left division. If available, System Identification Toolbox provides ARMA fitting/forecasting (`armax`, `forecast`); record dependencies and validate model state/horizon behavior. Do not repeatedly feed hidden actual samples to a one-step predictor.

For centered history vector `u`, estimate `C=E[u*u']` and `r_h=E[u*a(k+h)]` on permitted training data. Solve `(C+lambda*I)*w_h=r_h`; tune regularization on validation data. Estimate/remove means using training data or explicitly permitted past context.

## Handoff and completion

Get clean data from 1, permitted statistics from 2 and frozen gaps/interfaces from 3A. Supply position forecasts, settings, diagnostics and failures for each method family. Explain MA noise-versus-lag, ARMA order/overfitting/stability and Wiener stationarity/covariance assumptions. AR and Wiener can coincide under compatible assumptions; explain this rather than counting duplicate methods as independent evidence. Provide selected figures and your own explanations to the integrator.
