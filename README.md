# 5SC29 Group 12 — Vehicle Gap Reconstruction

MATLAB team project, TU/e, 2026–2027.

**Research question:** how does the length of an unobserved interval affect vehicle-position reconstruction, and how does this depend on the driving regime?

This repository contains the project structure, task briefs and proposed collaboration contracts. **No methods have been implemented or evaluated yet.** Confirm the proposed experiment settings together before analysis.

## Start here

1. Read [task division](docs/TASK_DIVISION.md), then your individual brief.
2. Agree on [data/function interfaces](docs/INTERFACES.md) and [evaluation](docs/EVALUATION.md).
3. Follow [collaboration instructions](CONTRIBUTING.md).
4. In MATLAB, run `setup_project` from the repository root.
5. Develop functions in your assigned directory; explain your work in your own notebook. Integrate the final Live Script and poster through reviewed pull requests.

## Five members, five working branches

| Task | Branch | Code directory | Owner |
| --- | --- | --- | --- |
| 1 — Preprocessing, regimes, poster | `task/1-data-preprocessing` | `src/preprocessing/` | Pending |
| 2 — Correlation, spectra, noise | `task/2-correlation-spectra` | `src/correlation/` | Pending |
| 3A — LS/ML, baselines, evaluation | `task/3a-ls-ml-evaluation` | `src/estimation/`, `src/evaluation/` | Pending |
| 3B — Linear filtering, AR/ARMA, Wiener | `task/3b-linear-arma-wiener` | `src/linear_filtering/` | Xinran / `xinran-2` |
| 3C — Kalman filtering, RTS smoothing | `task/3c-kalman-smoothing` | `src/kalman/` | Pending |

`main` is the integration branch. Each task branch has its own entry README and `docs/CURRENT_TASK.md`, and inherits the shared documents and all five briefs. Branches do not restrict access to individual members.

## Repository map

```text
config/                 Shared experiment configuration
data/                   Instructions; raw/processed data stay local
docs/                   Requirements, responsibilities and contracts
notebooks/              Per-person analysis, then final Live Script
poster/                 Editable poster and final export
results/                Reviewed summaries and selected figures
src/preprocessing/      Task 1
src/correlation/        Task 2
src/estimation/         Task 3A methods
src/evaluation/         Shared scorer and gap generator (Task 3A)
src/linear_filtering/   Task 3B
src/kalman/             Task 3C
src/shared/             Reviewed reusable helpers
setup_project.m         Add paths without running analysis
```

## Course requirements

Reconstruct deliberately hidden positions in an I-80 vehicle trajectory; compare with withheld recorded coordinates. Dataset: [US DOT NGSIM](https://data.transportation.gov/d/8ect-6jqj).

Submit a notebook (MATLAB Live Script is permitted) containing code, results, choices and interpretation, plus a poster summarizing the project. **Both are due 12 January 2027 at 12:00 noon, Europe/Amsterdam, through the Canvas group.** Poster session: 13:30–17:15 that day. Canvas groups lock after the deadline.

Technical correctness, method understanding, course-method coverage, poster quality and individual answers matter. No method is required to win. AI may assist development, but students must write the final submitted prose themselves and justify/evaluate tool use. See [requirements and official sources](docs/REQUIREMENTS.md).

## Before benchmarking

- [ ] Confirm the other four owners and their GitHub usernames.
- [ ] Verify trajectory IDs, coordinate, units, timing and artifacts.
- [ ] Agree which measurements disappear during a gap.
- [ ] Freeze splits, shared gaps and validation-based tuning rules.
- [ ] Confirm MATLAB/toolbox availability and practical error tolerance.

This is a public team workspace. Do not commit credentials, private course documents or personal information. Public visibility does not grant teammates write access: confirmed collaborators must be added separately.
