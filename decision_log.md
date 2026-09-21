# Decision Log

## Decision: root-cause the recurring `TypeError`s as a dtype bug, not a scaling/multicollinearity issue
**Date:** September 2026
**Context:** repeated `TypeError`/`ValueError` failures during VIF calculation and
model fitting were initially attributed (in an earlier working session) to a lack of
feature scaling and to unstable multicollinearity handling, with a proposed fix
involving `VarianceThreshold`, iterative VIF removal wrapped in a new helper function,
and standardization via `StandardScaler`.
**Finding:** the actual error evidence (visible in the notebook's own traceback text)
was `TypeError: ufunc 'isfinite' not supported for the input types...` and
`ValueError: Pandas data cast to numpy dtype of object`. A diagnostic pass showed the
one-hot-encoded columns were `bool` dtype rather than numeric — a `pandas` version
behavior in `pd.get_dummies`, unrelated to scaling or multicollinearity. No
`statsmodels` "condition number" warning appeared anywhere in the actual run logs.
**Decision:** fix at the source with `pd.get_dummies(df, drop_first=True, dtype=int)`.
Do not adopt the proposed `VarianceThreshold` / `StandardScaler` pipeline for this
issue — it would not have fixed it, since the root cause was a data type, not variance
or scale.
**Rationale:** proposing a fix for a plausible-sounding but different problem than the
one actually occurring is the same failure pattern flagged in the original external
audit (a solution that reads as rigorous but was not checked against the actual error).

## Decision: reject switching the final model from Logit to OLS
**Date:** September 2026
**Context:** an alternative implementation proposed finishing the pipeline with
`sm.OLS(y, X_const).fit()` instead of `sm.Logit(...)`.
**Decision:** kept `sm.Logit`. Rejected the `OLS` alternative.
**Rationale:** `Exited` is a binary (0/1) outcome. Fitting it with ordinary least
squares produces a linear probability model: predicted values are not constrained to
[0, 1], residuals are heteroskedastic by construction for a binary outcome, and
standard OLS inference (the same summary table the proposal relied on) is not valid
under those conditions. Logistic regression is the methodologically appropriate choice
here and was already working correctly; switching to OLS would have been a regression
in rigor, not an improvement.

## Decision: do not add `VarianceThreshold` to the pipeline
**Date:** September 2026
**Context:** proposed as a step to remove near-constant features before VIF analysis.
**Decision:** not adopted.
**Rationale:** none of the 17 candidate features are near-constant in this dataset (see
`df.describe()` / dummy-encoded value counts) — there is no problem for this step to
solve here. Adding an unused, unnecessary preprocessing step increases surface area for
bugs (this is also part of how the dtype issue above went undiagnosed for longer than
necessary) without a documented reason tied to actual data behavior.

## Decision: reject "temporal train/test split" as a fix for the Complain leakage question
**Date:** September 2026
**Finding:** the dataset (Bank Customer Attrition Insights, Kaggle) is a static,
cross-sectional snapshot with no date or timestamp column of any kind. A temporal split
cannot be constructed from this data.
**Decision:** replaced with a comparative approach — train and report two models, with
and without `Complain`, using an independent backward-elimination run for each (not
simply dropping `Complain` from the final feature list) so other variables get a fair
chance to take its place.
**Result (v0.2.0):** Track A (with `Complain`) reaches 99.85% accuracy / 99.51% recall,
independently flagged by `statsmodels` as showing quasi-separation. Track B (without
`Complain`) reaches 80.95% accuracy but only 14.22% recall — barely above the
majority-class baseline (~79.6%) and not usable standalone. Both facts are now reported
together rather than either being presented alone.

## Decision: version numbers stay below 1.0.0 until Track B's recall problem is addressed
**Date:** September 2026
**Context:** the leakage question is now answered (v0.2.0), but this uncovered a new,
unresolved problem: no version of this model currently has both acceptable recall and
a defensible predictive (non-leaking) feature set.
**Decision:** stay below `v1.0.0`. `v1.0.0` is reserved for a version where either (a) a
non-leaking model reaches usable recall, or (b) the project explicitly and permanently
scopes itself to detection-only (`Complain`-based) use, with that scope stated up front
rather than discovered by a reader.

## Decision: keep revision history visible instead of replacing the repository
**Date:** September 2026
**Context:** the project owner's stated goal is for reviewers to see ongoing,
disciplined revision of existing work over time, not a pattern of abandoning and
restarting projects.
**Decision:** this repository keeps its original name and continues its tag/changelog
history (v0.1.0 -> v0.2.0 -> ...) rather than being deleted and recreated. The original,
flawed version remains visible in git history and in this changelog rather than being
erased.
