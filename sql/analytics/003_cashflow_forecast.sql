-- ==========================================================
-- Cash Flow Forecast (Next 3 Months)
-- Using cashflow_assumptions table
-- ==========================================================

WITH forecast AS (
    SELECT
        month,
        expected_income,
        expected_fixed_cost,
        expected_variable_cost,
        (expected_fixed_cost + expected_variable_cost) AS expected_total_cost,
        (expected_income - (expected_fixed_cost + expected_variable_cost)) AS forecast_net_cashflow
    FROM finance.cashflow_assumptions
),
running_balance AS (
    SELECT
        month,
        expected_income,
        expected_fixed_cost,
        expected_variable_cost,
        expected_total_cost,
        forecast_net_cashflow,
        SUM(forecast_net_cashflow) OVER (ORDER BY month) AS running_cash_balance
    FROM forecast
)

SELECT *
FROM running_balance
ORDER BY month;
