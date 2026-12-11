# Changelog

Tag every release (`v0.1.0`, `v0.2.0`, …). `copier copy` uses the latest tag; `copier update` moves a project to it.

## v0.1.0 (2026-12-11)

- First version (prep item S1): src layout, uv with Python 3.11 and optional extras, Hydra configs, provenance in every Parquet file, local MLflow (SQLite), pytest, pre-commit with a data guard, CI (Linux on push, Windows on PR/weekly), README/HANDOVER/CITATION.
- Laptop first: parallel sweeps with Hydra's joblib launcher (`hydra/launcher=joblib`). Cluster templates (SLURM, Snakemake, Apptainer) only with `uses_cluster = true`; switch on later with `uvx copier update --data uses_cluster=true`.
