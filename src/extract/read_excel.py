import pandas as pd

def read_transactions_excel(path: str) -> pd.DataFrame:
    return pd.read_excel(path)

def read_budget_excel(path: str) -> pd.DataFrame:
    return pd.read_excel(path)

def read_cashflow_assumptions_excel(path: str) -> pd.DataFrame:
    return pd.read_excel(path)
