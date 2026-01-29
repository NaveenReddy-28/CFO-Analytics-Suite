-- ==========================================================
-- Overspend Summary (only categories where actual > budget)
-- ==========================================================

WITH bva AS (
    WITH actuals AS (
        SELECT
            DATE_TRUNC('month', transaction_date)::date AS month,
            category,
            department,
            SUM(amount) AS actual_amount
        FROM finance.transactions
        WHERE type = 'Expense'
        GROUP BY 1, 2, 3
    ),
    budgets AS (
        SELECT
            DATE_TRUNC('month', month)::date AS month,
            category,
            department,
            SUM(budget_amount) AS budget_amount
        FROM finance.budgets
        GROUP BY 1, 2, 3
    )
    SELECT
        COALESCE(a.month, b.month) AS month,
        COALESCE(a.category, b.category) AS category,
        COALESCE(a.department, b.department) AS department,
        COALESCE(b.budget_amount, 0) AS budget_amount,
        COALESCE(a.actual_amount, 0) AS actual_amount,
        (COALESCE(a.actual_amount, 0) - COALESCE(b.budget_amount, 0)) AS variance_amount
    FROM actuals a
    FULL OUTER JOIN budgets b
        ON a.month = b.month
        AND a.category = b.category
        AND a.department = b.department
)

SELECT
    month,
    category,
    department,
    budget_amount,
    actual_amount,
    variance_amount
FROM bva
WHERE variance_amount > 0
ORDER BY variance_amount DESC;
