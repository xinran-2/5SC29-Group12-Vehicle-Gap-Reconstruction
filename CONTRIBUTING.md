# Collaboration workflow

## Initial checkout

```bash
git clone https://github.com/xinran-2/5SC29-Group12-Vehicle-Gap-Reconstruction.git
cd 5SC29-Group12-Vehicle-Gap-Reconstruction
git fetch origin
# Replace with your own task branch:
git switch --track origin/task/3b-linear-arma-wiener
```

If already checked out locally, use `git switch task/3b-linear-arma-wiener`. MATLAB Git integration may use the same branches.

## Daily work

1. Commit or stash local changes before switching/merging.
2. Fetch and merge `origin/main` into your task branch; resolve conflicts there.
3. Work in your assigned directory. Coordinate shared interfaces/configuration/evaluation first.
4. Commit related changes with clear messages and push the task branch.
5. Open a pull request targeting `main`; ask another member to review correctness and integration.
6. Merge after resolving comments and validating relevant checks. This is a team convention; branch protection is not configured by these documents.

```bash
git fetch origin
git merge origin/main
git add src/linear_filtering notebooks
git commit -m "Add causal moving-average velocity baseline"
git push -u origin task/3b-linear-arma-wiener
```

Do not force-push shared task branches. Keep the five task branches after merging and reuse them. Keep `main` reproducible.

## MATLAB collaboration

- Reusable algorithms belong in `.m` functions; explanations belong in notebooks.
- Each member owns a separate `.mlx`. One integrator edits `notebooks/final_project.mlx`.
- Use `fullfile` and project-relative paths; no personal absolute paths, globals or hidden base-workspace dependencies.
- Record MATLAB release and required toolboxes; never install dependencies silently.
- Keep raw data and large intermediates local. Commit reviewed small summaries and selected figures with provenance.
- A PR states what changed, assumptions, information set, data/configuration version, checks actually run and limitations.

The initial task-branch README and `docs/CURRENT_TASK.md` are task entry pages. Preserve the shared `main` README when integrating. Method documentation belongs in `docs/tasks/` or the corresponding `src/` directory. Resolve README conflicts deliberately rather than overwriting the integration overview.

Use issues for unresolved technical decisions and PRs for reviewable work. Updates should link the commit/results and state completed work, required input and next handoff. Chat messages are not the only copy of code.

## AI use

Record what a tool helped with, why it was useful, what was independently checked and its limitations. The submitted analysis/poster prose must be student-authored according to the Canvas announcement. Repository planning documents are scaffolding, not ready-to-submit assignment text.
