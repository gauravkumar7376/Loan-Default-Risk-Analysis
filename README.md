# Loan Default Risk Analysis

An end-to-end data analytics project focused on identifying loan default patterns, understanding borrower risk factors, and generating actionable business insights using Python, SQL, and Power BI.

## 1. Project Overview

The objective is to analyze loan data, identify high-risk borrower segments, and understand the factors contributing to loan defaults within 12 months.

## 2. Skills & Tools

| Area | Tools |
|---|---|
| SQL Analysis | SQL Server |
| Data Cleaning & EDA | Python, Pandas, NumPy |
| Data Visualization | Matplotlib, Seaborn |
| Dashboard Development | Power BI, DAX |
| Reporting & Presentation | Gamma, PowerPoint |

## 3. Project Workflow

**1. Data Cleaning & EDA – Python**
- Loaded and explored the dataset using Pandas.
- Handled missing values, duplicates, incorrect data types, and outliers.
- Performed exploratory data analysis.
- Created additional features such as Income Bracket, Age Group, and Loan-to-Income Ratio.

**2. Business Analysis – SQL**
- Imported the cleaned dataset into SQL Server.
- Used aggregations, CASE statements, CTEs, and Window Functions.
- Analyzed default rates across income, employment, credit scores, DTI ratios, and loan types.
- Identified high-risk borrower segments.

**3. Dashboard Development – Power BI**
- Built an interactive dashboard to monitor loan performance and default risk.
- Created KPI cards, trend analysis, loan distribution, and geographical visualizations.
- Used DAX measures and interactive filters.

**4. Reporting & Presentation**
- Documented findings and business insights in a project report.
- Created a presentation using Gamma.

## 4. Dataset

- Original Records: 15,170
- Cleaned Records: 10,846
- Columns: 22
- Analysis Period: 2021–2024

## 5. Dashboard Preview

<img width="1200" height="731" alt="Screenshot 2026-12-20 185930" src="https://github.com/user-attachments/assets/c4dcaeb4-dc9f-4cce-a209-7a6bdc13d13c" />

**Key Metrics**

| Metric | Value |
|---|---:|
| Total Loans | 10.81K |
| Default Rate | 32.12% |
| Defaulted Loans | 3.479K |
| High-Risk Loans | 1.304K |

## 6. Key Business Insights

- Business loans recorded the highest default rate at 40.2%.
- Borrowers with credit scores of 600 or below had a 53.3% default rate.
- Maharashtra, Uttar Pradesh, and Karnataka were key states for default monitoring.
- Higher DTI ratios were associated with increased default risk.
- Loan defaults peaked in 2023.

## 7. Business Recommendations

- Introduce stricter lending criteria for borrowers with high DTI ratios.
- Strengthen credit checks for low-credit-score borrowers.
- Apply additional income verification for high-risk loan types.
- Monitor high-risk active loans for early intervention.
- Prioritize risk monitoring in high-default states.

## 8. Project Files

| File | Description |
|---|---|
| `Loan Default Risk.ipynb` | Python data cleaning, EDA, and feature engineering |
| `SQLQuery1.sql` | SQL queries for business analysis |
| `Clean Calculated Loan Default Risk.csv` | Final cleaned dataset |
| `Loan Default Dashboard.pbix` | Interactive Power BI dashboard |
| `Loan Default Risk Analysis Report.pdf` | Detailed project documentation |
| `Loan Default Risk Analysis Presentation.pptx` | Final project presentation |
| `LICENSE` | Project license |

## 9. How to Run

1. Clone or download this repository.
2. Install the required Python libraries: `pandas`, `numpy`, `matplotlib`, and `seaborn`.
3. Open `Loan Default Risk.ipynb` in Jupyter Notebook and run the cells.
4. Import `Clean Calculated Loan Default Risk.csv` into SQL Server.
5. Execute the queries in `SQLQuery1.sql`.
6. Open `Loan Default Dashboard.pbix` in Power BI Desktop.
7. Explore the report and presentation for detailed findings.

---

**Key Skills:** SQL | Python | Pandas | EDA | Data Cleaning | Power BI | DAX | Business Analysis
