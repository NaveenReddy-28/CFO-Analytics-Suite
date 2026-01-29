from pathlib import Path

from src.config.db import get_db_engine
from src.extract.read_excel import (
    read_transactions_excel,
    read_budget_excel,
    read_cashflow_assumptions_excel,
)
from src.transform.clean_data import (
    clean_transactions,
    clean_budget,
    clean_cashflow_assumptions,
)
from src.load.load_to_db import load_dataframe

BASE_DIR = Path(__file__).resolve().parents[1]
DATA_DIR = BASE_DIR / "data" / "raw"

TRANSACTIONS_FILE = DATA_DIR / "transactions.xlsx"
BUDGET_FILE = DATA_DIR / "budget.xlsx"
CASHFLOW_FILE = DATA_DIR / "cashflow_assumptions.xlsx"


def main():
    print("✅ Starting CFO Analytics Suite ETL Pipeline...")

    # 1) Connect to DB
    engine = get_db_engine()
    print("✅ DB engine created successfully!")

    # 2) Read Excel files
    print("📥 Reading Excel files...")
    tx_df = read_transactions_excel(str(TRANSACTIONS_FILE))
    budget_df = read_budget_excel(str(BUDGET_FILE))
    cashflow_df = read_cashflow_assumptions_excel(str(CASHFLOW_FILE))

    # 3) Clean / Transform
    print("🧹 Cleaning data...")
    tx_df = clean_transactions(tx_df)
    budget_df = clean_budget(budget_df)
    cashflow_df = clean_cashflow_assumptions(cashflow_df)

    # 4) Load into PostgreSQL
    print("🗄️ Loading data into PostgreSQL...")
    load_dataframe(tx_df, "transactions", engine)
    load_dataframe(budget_df, "budgets", engine)
    load_dataframe(cashflow_df, "cashflow_assumptions", engine)

    print("🎉 ETL Completed Successfully!")


if __name__ == "__main__":
    main()
