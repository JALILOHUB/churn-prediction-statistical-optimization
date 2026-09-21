# Data Policy

## Dataset Source
This project uses the **Bank Customer Attrition Insights** dataset from Kaggle:
- Author: Maru Sagar
- Link: https://www.kaggle.com/datasets/marusagar/bank-customer-attrition-insights
- License: see the Kaggle dataset page for current terms

## Why the raw data is not committed to this repository
1. Kaggle's Terms of Service restrict redistribution of datasets outside the platform.
2. Reproducibility is achieved through code, not through storing a static copy.
3. Keeping the repository lightweight for faster cloning.

## How to obtain the data — Option A (recommended, automated)
```bash
python scripts/download_data.py
```
This script uses `kagglehub` and requires a Kaggle account. Authenticate once with:
```bash
kagglehub login
```
or by placing your `kaggle.json` API token at `~/.kaggle/kaggle.json`.

## How to obtain the data — Option B (manual fallback, no Kaggle CLI needed)
1. Visit the dataset page above and click "Download".
2. Extract the CSV file.
3. Place it at: `data/bank_customer_attrition.csv`

Both options result in the same file path, so the notebook and scripts work identically either way.

## Expected file after either option
- `data/bank_customer_attrition.csv` (raw dataset, gitignored — never commit this file)

## Known schema limitation (relevant to methodology — see main README > Limitations)
This dataset is a **static, cross-sectional snapshot**. It contains **no date or timestamp column**.
This has a direct consequence for how churn-leakage claims can be validated — see
`scripts/leakage_investigation.py` and the "Limitations" section of the main README.
