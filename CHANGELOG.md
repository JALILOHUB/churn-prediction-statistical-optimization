# Changelog

This file documents this project's revision history as a visible record of iteration —
this is a corrected and extended version of an earlier analysis, not a fresh rewrite
with the history discarded. See `decision_log.md` for the reasoning behind each change.

## [0.2.0] — Leakage investigation completed, honest results reported
**Date:** September 2026

### Fixed
- Root-caused and fixed a data-type bug that was causing repeated `TypeError`s during
  VIF and model fitting (`pd.get_dummies` defaulting to `bool` columns on this pandas
  version). Fixed at the source with `dtype=int`, removing the need for several
  workaround cells that had accumulated on top of the original code.
- Unified the data-loading path across the notebook and `data/README.md` /
  `scripts/download_data.py` / `setup.sh`: the notebook now checks for a local
  `data/bank_customer_attrition.csv` first and falls back to `kagglehub` only if it is
  missing, instead of re-downloading on every run.
- Replaced the single, unqualified 99.85% accuracy claim with a full comparative
  result (Track A vs. Track B — see below), completing the investigation opened in
  v0.1.0.

### Added — actual investigation results (previously placeholders)
| Metric | Track A (with `Complain`) | Track B (without `Complain`) |
|---|---|---|
| Final features | Age, IsActiveMember, Complain | CreditScore, Age, Balance, IsActiveMember |
| Accuracy | 99.85% | 80.95% |
| ROC-AUC | 99.86% | 76.90% |
| Recall | 99.51% | 14.22% |

- `statsmodels` itself flags Track A's fit with a quasi-separation warning ("a fraction
  0.35 of observations can be perfectly predicted"), independently corroborating the
  leakage concern raised in the original audit.
- New finding, not anticipated at the start of this investigation: Track B's recall
  (14%) is too low for standalone production use. This is now documented explicitly in
  the notebook's Limitations and Recommendations sections, rather than presenting
  Track B as an already-safe replacement.

### Changed
- Notebook renamed from `bank_customer_attrition_insights_V3.ipynb` to
  `bank_customer_attrition_insights.ipynb`. Version history now lives in this file and
  in git history/tags, not in the filename.
- Removed portfolio/methodology self-references from the notebook's introduction;
  reframed as a standard internal analysis memo answering a specific business question.

## [0.1.0] — Post-audit structural baseline
**Date:** September 2026

### Fixed (Critical, from external technical audit)
- Added `data/` and `visualizations/` directories with explicit policy READMEs,
  replacing a project structure that was documented but did not exist on disk.
- Added `requirements.txt`, `setup.sh`, and `scripts/download_data.py` for a
  reproducible environment, with a manual-download fallback for users without a
  Kaggle account.
- Identified that the previously proposed "temporal train/test split" fix for the
  `Complain` leakage question was not executable: the dataset has no timestamp column.
  Replaced with a comparative with/without-`Complain` modeling plan (executed in
  v0.2.0 above).

### Not yet fixed (carried into v0.2.0)
- Executive Summary still reported the original single 99.85% accuracy figure without
  the comparative context now available.
