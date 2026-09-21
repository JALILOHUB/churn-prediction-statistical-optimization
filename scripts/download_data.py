"""
Download the Bank Customer Attrition Insights dataset into data/.
Separated from the notebook so it can be run, tested, and reused independently
(see data/README.md for the manual fallback if this fails).
"""
import shutil
from pathlib import Path

import kagglehub

DEST = Path("data/bank_customer_attrition.csv")


def main() -> None:
    DEST.parent.mkdir(parents=True, exist_ok=True)
    cache_path = Path(
        kagglehub.dataset_download("marusagar/bank-customer-attrition-insights")
    )

    csv_candidates = list(cache_path.glob("*.csv"))
    if not csv_candidates:
        raise FileNotFoundError(
            f"No CSV file found in downloaded dataset at {cache_path}. "
            "Check the dataset page for the current file name."
        )

    shutil.copy(csv_candidates[0], DEST)
    print(f"Saved dataset to {DEST}")


if __name__ == "__main__":
    main()
