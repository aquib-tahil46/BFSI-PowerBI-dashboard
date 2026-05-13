# BFSI-PowerBI-dashboard
BFSI Analytics Dashboard | MySQL + Power BI | 7 business scenarios:  sales trend, revenue decline, region performance, loan defaults,  customer churn, branch KPI, product profitability | DAX measures | Star schema
# BFSI Analytics Dashboard
**MySQL + Power BI | 7 Business Scenarios | DAX | Star Schema**

## Overview
End-to-end BI project on a synthetic BFSI dataset — 26 transactions, 
20 customers, 5 branches, 11 products. Covers revenue trends, credit 
risk, customer churn, branch KPI, and product profitability.

## Tech Stack
MySQL → SQL Views → CSV → Power BI Desktop → DAX Measures

## 7 Business Scenarios
| # | Scenario | Visual | Finding |
|---|---|---|---|
| 1 | Sales Trend | Line Chart | Revenue fell 88% Jun→Oct 2024 |
| 2 | Revenue Decline | Waterfall | Steepest drop Oct (-0.85 MoM) |
| 3 | Region Performance | Bar Chart | North leads at 0.71M |
| 4 | Loan Default | Gauge | 50% default rate vs 5% benchmark |
| 5 | Customer Churn | Donut | 40% churn — all tenure < 10 months |
| 6 | Branch KPI | Bar + Card | 82% overall; Gamma Branch lowest |
| 7 | Product Profitability | Treemap | FD/Savings 67% margin vs Loan 24% |

## Data Model — Star Schema
                    dim_customer
                    (20 rows)
                         |
dim_product ——— fact_transactions ——— dim_branch
(11 rows)         (26 rows)           (5 rows)
                         |
                    dim_date
                    (365 rows)
 
## DAX Measures
- Total Revenue, Gross Profit, Margin %
- MoM Revenue Change (time intelligence)
- Default Rate %, Churn Rate %
- KPI Achievement % vs Target

## DAX Measures Reference
All measures organised into dedicated measure tables in Power BI:
Measure_bfsi
Total Revenue = SUM(fact_transactions[amount])
Total Cost = SUM(fact_transactions[cost])
Gross Profit = [Total Revenue] - [Total Cost]
Margin % = DIVIDE([Gross Profit], [Total Revenue], 0)
Gauge Min = 0
Gauge Max = 100
Gauge Target = 5
Monthly Target = 2150000 / 9
Time Intelligence
daxRevenue Prev Month =
CALCULATE([Total Revenue], DATEADD(dim_date[Date], -1, MONTH))

MoM Change % =
DIVIDE([Total Revenue] - [Revenue Prev Month], [Revenue Prev Month], 0)
Loan Default Rate
daxTotal Loans =
CALCULATE(COUNTROWS(fact_transactions), fact_transactions[loan_flag] = 1)

Defaulted Loans =
CALCULATE(COUNTROWS(fact_transactions), fact_transactions[defaulted] = 1)

Default Rate =
DIVIDE([Defaulted Loans], [Total Loans], 0) * 100
Churn Rate
daxTotal Customers = DISTINCTCOUNT(fact_transactions[customer_id])

Churned Customers =
CALCULATE(DISTINCTCOUNT(fact_transactions[customer_id]),
fact_transactions[churned] = 1)

Retained Customers = [Total Customers] - [Churned Customers]

Churn Rate % = DIVIDE([Churned Customers], [Total Customers], 0) * 100
Branch KPI Achievement
daxTarget KPI = 2150000
KPI Achievement % = DIVIDE([Total Revenue], 2150000, 0) * 100

## Data Cleaning
NULL values intentionally added and cleaned at SQL layer:
- dim_customer[region] → NULL replaced with 'Unknown'
- dim_product[category] → NULL replaced with 'Uncategorized'


## Key Insights
1. Revenue in structural decline
Revenue fell 88% from its June 2024 peak (0.33M) to October 2024 (0.04M). This is not seasonal variation — the waterfall chart confirms consistent month-on-month negative growth from July onwards.
2. Loan default rate is 10x the industry benchmark
At 50% default rate against a 5% industry benchmark, the credit portfolio is severely stressed. All defaulted accounts are concentrated in Personal Loan and Auto Loan products — the bank's highest-volume but lowest-margin products.
3. Customer churn is an onboarding problem
40% of customers churned. Every single churned customer had a tenure of less than 10 months. The bank is spending acquisition cost on customers who leave before becoming profitable. Fixing months 1–6 of the customer journey would directly reduce churn.
4. Gamma Branch is the weakest performer
At 0.24M actual revenue against a 2.15M combined target, Gamma Branch (Kolkata) has the largest gap. Alpha Branch also underperforms. Both branches have a higher proportion of Loan products in their portfolio — linking branch underperformance directly to product mix.
5. The most profitable products are the least sold
Savings Account and Fixed Deposit deliver 67% margin. Term Insurance delivers 55% margin. Yet the bank's transaction volume is dominated by Loan products (Personal Loan 24%, Auto Loan 27%, Home Loan 34% margin). Strategic rebalancing toward liability and insurance products would significantly improve overall profitability without increasing credit risk.

## Dashboard Pages
Page 1 — Revenue & Risk

Sales Trend (line chart)
Revenue Decline (waterfall chart)
Loan Default Analysis (gauge)
Region Performance (clustered bar)
Slicers: Month, Region, Category

Page 2 — Customer & Product

Customer Churn Analysis (donut chart)
Branch KPI: Actual vs Target (clustered bar)
Overall KPI Achievement (card — 82%)
Product Profitability Analysis (treemap)
Slicers: Month, Region, Category

## File Structure
bfsi-powerbi-dashboard/
│
├── README.md
│
├── sql/
│   ├── schema.sql          ← CREATE TABLE statements (4 tables)
│   ├── insert_data.sql     ← INSERT statements (26 transactions)
│   ├── data_cleaning.sql   ← NULL audit + UPDATE fix
│   └── views.sql           ← 6 analytical views
│
├── pbix/
│   └── BFSI_project.pbix   ← Power BI Desktop file
│
├── pdf/
│   └── BFSI_Analytics_Dashboard.pdf  ← Static export (both pages)
│
└── screenshots/
    ├── page1_revenue_risk.png
    └── page2_customer_product.png

## How to Use
Option A — View PDF (no software needed)
Download pdf/BFSI_Analytics_Dashboard.pdf and open in any PDF viewer.
Option B — Open in Power BI Desktop (interactive)

Download and install Power BI Desktop (free) from microsoft.com/powerbi
Download pbix/BFSI_project.pbix
Open the file — all visuals load immediately from embedded data
Use slicers to filter by Month, Region, and Product Category

Option C — Recreate from scratch

Run sql/schema.sql in MySQL Workbench
Run sql/insert_data.sql
Run sql/data_cleaning.sql
Run sql/views.sql
Export each view as CSV
Load CSVs into Power BI Desktop
Build star schema relationships
Add DAX measures from this README

## Files
| File | Description |
|---|---|
| `BFSI_project.pbix` | Power BI Desktop file — open for full interactivity |
| `BFSI_Analytics_Dashboard.pdf` | Static 2-page export of both dashboard pages |
| `sql/BFSI_project.sql` | Complete SQL script — schema, data, cleaning, 6 views |

## Author
**Aquib Tahil** | BFSI Analytics | 9+ years | ICICI Bank & Axis Bank

- GitHub: [aquib-tahil46](https://github.com/aquib-tahil46)
- LinkedIn: [aquibtahil](https://www.linkedin.com/in/aquibtahil/)
- Tableau Public: [aquib.tahil](https://public.tableau.com/app/profile/aquib.tahil/vizzes)
- Salesforce Tableau Certified — Desktop Foundations (April 2026)
