-- ==========================================================
-- CFO Analytics Suite - Database Schema
-- File: 001_create_tables.sql
-- Database: cfo_analytics
-- ==========================================================

CREATE SCHEMA IF NOT EXISTS finance;

-- 1) Transactions table (Actuals)
CREATE TABLE IF NOT EXISTS finance.transactions (
    transaction_id      VARCHAR(50) PRIMARY KEY,
    transaction_date    DATE NOT NULL,
    description         TEXT,
    vendor              TEXT,
    category            VARCHAR(100) NOT NULL,
    payment_method      VARCHAR(50),
    amount              NUMERIC(14,2) NOT NULL,
    type                VARCHAR(20) NOT NULL CHECK (type IN ('Expense', 'Income')),
    department          VARCHAR(100) NOT NULL,
    created_at          TIMESTAMP DEFAULT NOW()
);

-- 2) Budgets table (Planned budget)
CREATE TABLE IF NOT EXISTS finance.budgets (
    budget_id       SERIAL PRIMARY KEY,
    month           DATE NOT NULL,
    category        VARCHAR(100) NOT NULL,
    department      VARCHAR(100) NOT NULL,
    budget_amount   NUMERIC(14,2) NOT NULL,
    created_at      TIMESTAMP DEFAULT NOW(),
    UNIQUE(month, category, department)
);

-- 3) Cashflow assumptions (Forecast helper table)
CREATE TABLE IF NOT EXISTS finance.cashflow_assumptions (
    assumption_id           SERIAL PRIMARY KEY,
    month                   DATE NOT NULL UNIQUE,
    expected_income         NUMERIC(14,2) NOT NULL,
    expected_fixed_cost     NUMERIC(14,2) NOT NULL,
    expected_variable_cost  NUMERIC(14,2) NOT NULL,
    created_at              TIMESTAMP DEFAULT NOW()
);
