# Changelog

Tag every release (`v0.1.0`, `v0.2.0`, …). `copier copy` uses the latest tag; `copier update` moves a project to it.

## v0.1.8 (2026-12-22)

- The README of the shared layer (`kind: shared`) describes all three models (ALN, Stuart–Landau, Wilson–Cowan), the virtual subjects and the shared feature set, as the `ei-shared` README does; it described the Wilson–Cowan mapping only. Thesis projects are unchanged.

## v0.1.7 (2026-12-22)

- New projects pin the shared layer at `ei-shared` v0.7.0, which adds the shared feature set `features-v0` (`ei_shared.features`, prep item S3): spectra, specparam and alpha peak, AEC raw and orthogonalised and wPLI in five bands, BOLD static FC and network summaries, computed by the same code from simulated data and from MNE Raw/Epochs. The S2 subject simulator now records these features (`reference-v3`). Breaking for S2 users: epochs must be at least 4 s long; `aec_alpha_orth`/`aec_alpha_raw` are now `aec_orth_alpha_mean`/`aec_raw_alpha_mean`; `relpow_gamma` is split into `relpow_low_gamma`/`relpow_high_gamma`; `spectral_version` is replaced by `features_version`; spectral values change with the new settings, so do not mix `reference-v2` and `reference-v3` results. Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.6 (2026-12-22)

- New projects pin the shared layer at `ei-shared` v0.6.0, which adds structural variation to the S2 subject simulator on `aln_v1` and `sl_v1`: one of neurolib's 7 individual HCP connectomes per subject (`connectome: {individual: 0-6 | draw}`) and/or log-normal jitter of weights and lengths, each subject's coupling being a fraction of its own connectome's threshold. Existing subject files run as before. Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.5 (2026-12-22)

- New projects pin the shared layer at `ei-shared` v0.5.0, in which the S2 subject simulator (`ei_shared.sim`) runs on the control models: schema `virtual-subject-v1` with working point `aln_v1` (default), `sl_v1` or `control_v0`, and variation `threshold-v0` (each subject's coupling drawn as a fraction of the noise-free threshold). Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade. After upgrading, subject files without a `schema` key run on `aln_v1`; add `schema: virtual-subject-v0` to keep them on `control_v0`.

## v0.1.4 (2026-12-20)

- New projects pin the shared layer at `ei-shared` v0.4.0, which adds the two control models after `criteria-v1` (`ei_shared.control.models`): driven Stuart–Landau `sl_v1` as the reference fit and ALN `aln_v1` as the E/I model, with project defaults (perturbation sets, baselines, reference effects). It also adds the S2 reference simulation (`ei_shared.sim`: virtual subjects and cohorts from YAML, on `control_v0`), BOLD from a neural drive (`ei_shared.bold`) and envelope FC (`ei_shared.envelope_fc`, new dependency `mne`). `control_v0` stays available. Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.3 (2026-12-16)

- New projects pin the shared layer at `ei-shared` v0.3.0, which adds the control working point `control_v0` (`ei_shared.control.working_point.setup()`, prep item S2), its criteria (`criteria-v0`), a Wilson–Cowan network with per-node parameters (`ei_shared.network`) and spectral features with fixed settings (`ei_shared.spectral`, `spectral-v1`). Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.2 (2026-12-15)

- New projects pin the shared layer at `ei-shared` v0.2.0, which adds the single-node regime atlas (`ei_shared.atlas`, prep item D1: regimes, validity criteria, prior-range information and spectral features; data via `atlas.load()`) and a provisional LFP proxy (`ei_shared.signals`). Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.1 (2026-12-14)

- New projects pin the shared layer at `ei-shared` v0.1.0, which adds the timing and accuracy harness (`python -m ei_shared.bench`, prep item S6) and brings neurolib with it. Existing projects keep their tag; change it in `pyproject.toml` and run `uv lock` to upgrade.

## v0.1.0 (2026-12-11)

- First version (prep item S1): src layout, uv with Python 3.11 and optional extras, Hydra configs, provenance in every Parquet file, local MLflow (SQLite), pytest, pre-commit with a data guard, CI (Linux on push, Windows on PR/weekly), README/HANDOVER/CITATION.
- Laptop first: parallel sweeps with Hydra's joblib launcher (`hydra/launcher=joblib`). Cluster templates (SLURM, Snakemake, Apptainer) only with `uses_cluster = true`; switch on later with `uvx copier update --data uses_cluster=true`.
