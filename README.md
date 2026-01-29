# CFO Analytics Suite (ETL + SQL + Power BI Dashboard)

A complete **Data Analytics project** that builds a CFO-style reporting system using **Python ETL + PostgreSQL + SQL analytics + Power BI visualization**.  
The pipeline ingests finance Excel files, cleans & validates data, loads it into a relational database, and produces analytics-ready tables for **Budget vs Actual, Overspend tracking, and Cashflow forecasting**.

---

## 📌 Why this project matters (Business Value)
- Helps finance teams monitor **budget utilization**, detect **overspending**, and track **monthly expense trends**
- Enables CFO-level decision making through **structured reporting + forecasting**
- Demonstrates complete **data pipeline + analytics + BI dashboard workflow**

---

## ✅ Skills Demonstrated (Recruiter Keywords)
**Data Analytics • ETL Pipeline • SQL • PostgreSQL • Power BI • Data Cleaning • Data Modeling • KPI Reporting • Financial Analytics • Forecasting • Python • Pandas • SQLAlchemy • Data Validation • Dashboarding • Git/GitHub**

---

## 🛠️ Tech Stack
- **Python** (Pandas, SQLAlchemy)
- **PostgreSQL**
- **Power BI**
- **Excel**
- **Git & GitHub**

---

## 🗂️ Dataset
Input Excel files stored in `data/raw/`:
- `transactions_sample.xlsx` → income + expense transactions  
- `budget_sample.xlsx` → monthly budgets  
- `cashflow_assumptions_sample.xlsx` → forecast assumptions  

---

## ⚙️ Pipeline Workflow
1. Extract: Read finance Excel data  
2. Transform: Clean dates, casing, missing values  
3. Load: Write into PostgreSQL schema `finance`  
4. Analytics: Run SQL queries for reporting  
5. BI: Connect Power BI to PostgreSQL for visualization  

---

## 🗄️ PostgreSQL Tables Created
Schema: `finance`

| Table | Description |
|------|-------------|
| `finance.transactions` | All income + expense transactions |
| `finance.budgets` | Monthly budgets by category/department |
| `finance.cashflow_assumptions` | Inputs for forecasting |

---

## 📊 Analytics (SQL Outputs)
SQL queries stored in `sql/analytics/`

| Query | Insight |
|------|--------|
| `001_budget_vs_actual.sql` | Budget vs Actual + variance |
| `002_overspend_summary.sql` | Overspend detection summary |
| `003_cashflow_forecast.sql` | Net cashflow + running balance |

---

## 📈 Power BI Dashboard
Built KPIs & visuals for:
- Total Budget
- Total Actual Expense
- Variance Amount & Variance %
- Overspend by Category
- Cashflow Forecast (Net + Running Balance)

Dashboard screenshots are available in:
`docs/screenshots/`

---

## 🚀 How to Run
### 1) Install Dependencies
```bash
pip install -r requirements.txt


##  Project Structure

```bash
CFO-Analytics-Suite/
│
├── data/
│   └── raw/                         # Excel input files
│
├── docs/
│   └── screenshots/                 # Dashboard output images
│
├── sql/
│   └── analytics/                   # SQL analytics queries
│
├── src/
│   ├── config/                      # DB config loader
│   ├── extract/                     # Read Excel
│   ├── transform/                   # Clean data
│   ├── load/                        # Load to PostgreSQL
│   └── run_pipeline.py              # Main pipeline runner
│
├── requirements.txt
├── .env.example
├── README.md
└── LICENSE
