import pandas as pd

def clean_transactions(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df.columns = [c.strip().lower() for c in df.columns]

    df["transaction_date"] = pd.to_datetime(df["transaction_date"], errors="coerce")
    df["amount"] = pd.to_numeric(df["amount"], errors="coerce")

    df["type"] = df["type"].astype(str).str.strip().str.title()
    df["category"] = df["category"].astype(str).str.strip().str.title()
    df["department"] = df["department"].astype(str).str.strip().str.title()

    # Remove bad rows
    df = df.dropna(subset=["transaction_id", "transaction_date", "category", "amount", "type", "department"])
    return df


def clean_budget(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df.columns = [c.strip().lower() for c in df.columns]

    df["month"] = pd.to_datetime(df["month"], errors="coerce")
    df["budget_amount"] = pd.to_numeric(df["budget_amount"], errors="coerce")

    df["category"] = df["category"].astype(str).str.strip().str.title()
    df["department"] = df["department"].astype(str).str.strip().str.title()

    df = df.dropna(subset=["month", "category", "department", "budget_amount"])
    return df


def clean_cashflow_assumptions(df: pd.DataFrame) -> pd.DataFrame:
    df = df.copy()
    df.columns = [c.strip().lower() for c in df.columns]

    df["month"] = pd.to_datetime(df["month"], errors="coerce")
    df["expected_income"] = pd.to_numeric(df["expected_income"], errors="coerce")
    df["expected_fixed_cost"] = pd.to_numeric(df["expected_fixed_cost"], errors="coerce")
    df["expected_variable_cost"] = pd.to_numeric(df["expected_variable_cost"], errors="coerce")

    df = df.dropna(subset=["month", "expected_income", "expected_fixed_cost", "expected_variable_cost"])
    return df
