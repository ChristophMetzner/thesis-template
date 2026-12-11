# thesis-template

[Copier](https://copier.readthedocs.io/) template for the thesis projects of the portfolio *Explainable machine learning on fMRI and MEG functional connectivity* (preparation item S1). Every thesis repository and the shared simulation layer (`ei-shared`) are generated from it, so they share one layout, one toolchain and one way of recording provenance.

## What a generated project contains

- `src/<package>/` with `run.py` (Hydra entry point, MLflow logging), `io.py` (Parquet with embedded provenance) and `provenance.py`
- `configs/` (Hydra): `paths` (laptop/cluster), `task`, and empty `sim`, `features`, `model`, `cv` groups to be filled at the kick-off
- uv project pinned to Python 3.11, optional extras `sim`, `ml`, `torch`, `jax`, `mne`, and `ei-shared` pinned to a release tag
- pytest tests, pre-commit (ruff, nbstripout, large-file check, a guard that blocks `data/` and `results/`), GitHub Actions CI
- Parallel sweeps on the laptop with Hydra's joblib launcher (`--multirun ... hydra/launcher=joblib`)
- Only if `uses_cluster` is answered yes: `workflow/` with Snakemake pipeline, SLURM profile and array job, Apptainer definition. A laptop project adds them later with `uvx copier update --data uses_cluster=true`
- README, HANDOVER checklist (theses only), CITATION.cff, MIT licence

## Supervisor: new thesis

```powershell
.\scripts\new_thesis.ps1 -Round 2027A -ProjectId B7 -Slug cohort-generator -Student <github-name> -Title "..."
```

This creates the private repository `2027a-b7-cohort-generator` on your account, invites the student and prints the steps to send them. At the end of the project, after the student has pushed the tag `v1.0-handover`:

```powershell
.\scripts\new_thesis.ps1 -Round 2027A -ProjectId B7 -Slug cohort-generator -Student <github-name> -Handover
```

## Student: create the project

```bash
uvx copier copy gh:<owner>/thesis-template <folder>
```

Copier asks for the project ID, round, short name, title and the extras needed. The supervisor's script prints the full command.

## Changing the template

1. Edit files under `template/`, update `CHANGELOG.md`, push. The `Test template` workflow renders a thesis and the shared layer and runs their hooks and tests on Linux and Windows.
2. Tag a release: `git tag v0.2.0 && git push --tags`.
3. In each active project (and in `ei-shared`): `uvx copier update`, review the diff, commit.

Template-owned files (changed only through `copier update`): `.github/workflows/ci.yml`, `.pre-commit-config.yaml`, `.gitignore`, `.gitattributes`, `workflow/apptainer.def`, `workflow/profiles/`.

## Releasing the shared layer

`ei-shared` is generated with `kind = shared`. Changes come in as pull requests; each release is a tag (`v0.1.0`, …) that projects pin in `[tool.uv.sources]`. Never move an existing tag.
