-- ==========================================================
-- Budget vs Actual (Monthly)
-- ==========================================================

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

    (COALESCE(a.actual_amount, 0) - COALESCE(b.budget_amount, 0)) AS variance_amount,

    CASE
        WHEN COALESCE(b.budget_amount, 0) = 0 THEN NULL
        ELSE ROUND(
            ((COALESCE(a.actual_amount, 0) - COALESCE(b.budget_amount, 0))
             / COALESCE(b.budget_amount, 0)) * 100, 2
        )
    END AS variance_percent
FROM actuals a
FULL OUTER JOIN budgets b
    ON a.month = b.month
    AND a.category = b.category
    AND a.department = b.department
ORDER BY month, department, category;
