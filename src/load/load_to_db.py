import pandas as pd

def load_dataframe(df: pd.DataFrame, table_name: str, engine, schema: str = "finance"):
    df.to_sql(
        name=table_name,
        con=engine,
        schema=schema,
        if_exists="append",
        index=False,
        method="multi"
    )
