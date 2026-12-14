# Task 3C — Kalman filtering and RTS smoothing

Branch: `task/3c-kalman-smoothing`  
Owner: Pending  
Code: `src/kalman/`

- Define the CV model, state ordering, sampling interval and position/speed observation model.
- Implement forward Kalman filtering and prediction through the hidden interval.
- Implement RTS with explicitly permitted post-gap observations; label it two-sided.
- Use justified Q/R from Task 2, consistent with units and process-noise discretization.
- Inspect innovations, covariance behavior and sensitivity to initialization/noise assumptions.

## Handoff and completion

Return standard predictions to 3A. No hidden measurement updates under complete dropout. Initial-state estimates use allowed observations. If speed stays available, define another policy. Compare forward KF/RTS on shared cases with their information sets marked. Explain Q/R and possible position/speed error correlations. Include difficult cases. Choose the poster main result from evidence across methods, not a predetermined winner. Study L9 and L8 information-set distinctions.
