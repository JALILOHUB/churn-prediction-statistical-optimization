#!/bin/bash
# ============================================
# Reproducible environment bootstrap.
# Does NOT silently assume Kaggle auth is configured — checks first
# and gives clear next steps instead of failing deep inside a notebook run.
# ============================================
set -e

echo "==> Setting up virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi
source venv/bin/activate

echo "==> Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

echo "==> Checking for local dataset copy..."
if [ -f "data/bank_customer_attrition.csv" ]; then
    echo "    Found data/bank_customer_attrition.csv — skipping download."
else
    echo "    Not found. Attempting automated download via kagglehub..."
    if python scripts/download_data.py; then
        echo "    Download succeeded."
    else
        echo ""
        echo "!!  Automated download failed (likely missing Kaggle credentials)."
        echo "    Option A: run 'kagglehub login' (or place kaggle.json at ~/.kaggle/) and re-run this script."
        echo "    Option B: download manually — see data/README.md, Option B."
        echo ""
        exit 1
    fi
fi

echo ""
echo "==> Setup complete."
echo "Next steps:"
echo "  1. source venv/bin/activate"
echo "  2. jupyter notebook bank_customer_attrition_insights.ipynb"
echo "  (optional) run the leakage check on its own: python scripts/leakage_investigation.py"
