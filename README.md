<!--
  Paste each section below into the corresponding place in the main README.md,
  replacing the old version of that section entirely (including its old heading).
  Do not paste this instructional comment block itself.
-->

<!-- ============ SECTION: Project Structure ============ -->
## Project Structure
```text
.
├── README.md
├── CHANGELOG.md
├── decision_log.md
├── bank_customer_attrition_insights.ipynb   # main analysis notebook
├── requirements.txt
├── setup.sh                                  # one-command reproducible setup
├── .gitignore
├── LICENSE
├── data/
│   └── README.md                             # data sourcing policy (raw data gitignored)
├── visualizations/
│   └── README.md                             # generated charts policy
├── scripts/
│   └── download_data.py                      # standalone dataset download (manual fallback documented)
└── deployment_artifacts/                     # created by the notebook; gitignored (see .gitignore)
```

<!-- ============ SECTION: Executive Summary ============ -->
## Executive Summary

This project investigates customer churn in a bank customer dataset using a hybrid,
automated statistical variable-selection methodology (VIF + p-value backward
elimination), applied independently to two feature tracks.

### The central question and what we found
A first pass over this data showed one field, `Complain`, that appears to predict
churn almost perfectly. Because this dataset has no timestamp field, we could not
verify whether `Complain` is recorded before or after a customer's exit decision — so
instead of assuming an answer, we built and evaluated two models:

| | Track A — with `Complain` | Track B — without `Complain` |
|---|---|---|
| Final features | Age, IsActiveMember, Complain | CreditScore, Age, Balance, IsActiveMember |
| Accuracy | 99.85% | 80.95% |
| ROC-AUC | 99.86% | 76.90% |
| Recall | 99.51% | **14.22%** |

`statsmodels` itself flags Track A's fit as showing quasi-separation — independent
confirmation, from the fitting library, that `Complain` behaves differently from an
ordinary predictor.

**Track B's 14% recall is a real limitation, not a footnote:** the dataset's baseline
churn rate is ~20.4%, so a model that always predicts "stayed" already scores ~79.6%
accuracy. Track B is barely above that baseline and currently misses most actual
churners. Neither track is presented here as a finished, deployable model — see
Recommendations.

### What this project demonstrates
- A rigorous, automated, and reproducible variable-selection process, run independently
  for two competing hypotheses rather than assumed.
- Explicit identification of a quasi-separation / leakage risk, investigated with a
  real comparative model rather than a text disclaimer.
- Honest reporting of an unresolved follow-up problem (Track B's low recall) discovered
  during the investigation, rather than treating the leakage question as fully "solved"
  once Track A was flagged.

<!-- ============ SECTION: Limitations & Validity Considerations ============ -->
## Limitations & Validity Considerations

### 1. Quasi-separation in Track A
`Complain` correlates almost perfectly with `Exited` (0.996). Coefficients and
confidence intervals for this variable in Track A are statistically unstable — a
documented consequence of quasi-separation in logistic regression, confirmed directly
by `statsmodels`' own fit diagnostics.

### 2. No temporal field — the leakage direction cannot be verified with this dataset
The dataset is a static snapshot with no date or timestamp column. It is not possible
to determine, from the data alone, whether `Complain` was recorded before or after a
customer's decision to leave. Track A and Track B are the comparative alternative to an
out-of-time validation this dataset cannot support.

### 3. Track B's low recall
At 14% recall, Track B should not be read as "the safe replacement" for Track A without
qualification — it is currently a weak model that happens to avoid the leakage risk.
See Recommendations for the proposed next step.

### 4. Feature selection method may not match the business objective
P-value-based backward elimination optimizes for statistical significance on the full
training sample, not for recall on the minority (churned) class. This may explain why
Track B's recall is so low despite converging cleanly — features with real predictive
value for the minority class but p > 0.05 (e.g. `NumOfProducts`, `Satisfaction_Score`)
were dropped. A class-weighted or resampling-based approach was not tested in this
version.

### 5. Generalizability
Both models are trained on a single bank's dataset. Performance is not guaranteed to
transfer to other banks, markets, or regulatory environments without re-validation.

<!-- ============ SECTION: Recommendations ============ -->
## Recommendations

### High confidence
- Treat a filed complaint as an immediate retention-outreach trigger — justified
  operationally regardless of the leakage question.
- Do not report Track A's accuracy as expected performance for a proactive,
  before-the-fact churn model; it primarily measures whether a customer has already
  signaled dissatisfaction.

### Medium confidence
- `IsActiveMember` and `Age` are the most defensible proactive levers currently
  available — both survive independent selection in both tracks with consistent,
  significant coefficients.
- Before any production use of a Track-B-style model, re-run variable selection with
  a method that accounts for class imbalance (class weighting, resampling, or a
  non-linear algorithm) rather than shipping a 14%-recall model.

### Low confidence / not yet supported
- Any quantified ROI estimate for a complaint-response program — this project has no
  cost or intervention-outcome data to compute one.
- Presenting either track as a finished, deployable churn model without the
  class-imbalance follow-up above.
