# Sales & Revenue Performance Analytics

An end-to-end retail analytics project using **Python, SQL, and Power BI** to investigate sales performance, product profitability, discount impact, regional performance, and returns.

The objective is to identify where profitability is strong, where the business is losing money, and what actions could improve overall business performance.

---

## 1. Business Problem

A retail business generates substantial sales, but revenue alone does not indicate whether the business is profitable.

Differences in product performance, discounting strategies, and regional operations can create significant variations in profitability.

**Central Business Question:**

> How can a retail business improve its profitability by understanding its sales patterns, product performance, discount impact, and regional performance?

This project uses data analysis to answer that question and develop actionable business recommendations.

## 2. Project Objectives

- Evaluate overall sales, profit, and profit margin.
- Identify high-performing and underperforming product categories.
- Investigate loss-making product subcategories.
- Understand the relationship between discount levels and profitability.
- Compare regional sales and profit performance.
- Analyse returned orders and their associated sales value.
- Translate analytical findings into business recommendations.

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas | Data manipulation and transformation |
| Jupyter Notebook | Analysis and documentation |
| MySQL | Data querying and business analysis |
| Power BI | Interactive dashboard development |
| Microsoft Excel | Initial data inspection |

## 4. Dataset

**Dataset:** Sample Superstore Sales Dataset

The dataset contains three main tables:

- **Orders:** Transaction-level information, including sales, profit, products, customers, discounts, and shipping details.
- **Returns:** Information identifying returned orders.
- **People:** Regional manager information.

The dataset is simulated and is used for analytical and educational purposes. It does not represent the actual financial performance of a real retailer.

### Data Preparation

Data cleaning and validation were performed using Python.

| Metric | Records |
|---|---:|
| Original order records | 10,194 |
| Cleaned order records | 9,939 |
| Return records | 287 |
| Regional manager records | 4 |
| Unique orders | 4,981 |

Data preparation included:
- Checking and handling missing values.
- Identifying duplicate records.
- Correcting date data types.
- Identifying future-dated transactions.
- Defining an appropriate historical analysis cutoff.
- Preparing cleaned datasets for SQL and Power BI.

Future-dated order records were excluded from the historical analysis. Pending shipments were retained and identified separately.

## 5. Project Workflow

1. **Data Understanding:** Inspected the dataset and identified the available tables, columns, and business context.
2. **Data Cleaning:** Used Python and Pandas to clean, validate, and prepare the data.
3. **Exploratory Data Analysis:** Investigated sales, profitability, categories, discounts, regions, and returns.
4. **SQL Analysis:** Used aggregations, joins, CTEs, CASE statements, and window functions to answer business questions.
5. **Power BI Dashboard:** Developed interactive dashboards to communicate the findings.
6. **Business Recommendations:** Converted analytical observations into potential business actions.

## 6. Key Business Findings

### Finding 1: Overall Business Performance

| KPI | Value |
|---|---:|
| Total Sales | $2,282,434.18 |
| Total Profit | $285,797.71 |
| Profit Margin | 12.52% |
| Total Orders | 4,981 |

The business generated approximately $2.28 million in sales with a profit margin of 12.52%.

However, overall profitability masks significant differences across product categories and regions.

### Finding 2: Category Performance

| Category | Sales | Profit | Profit Margin |
|---|---:|---:|---:|
| Technology | $830,304.50 | $143,816.91 | 17.32% |
| Office Supplies | $713,620.07 | $122,575.59 | 17.18% |
| Furniture | $738,509.61 | $19,405.21 | 2.63% |

**Business Insight:**

Furniture generates more sales than Office Supplies but contributes substantially less profit.

Technology is the strongest category in terms of sales, profit, and profit margin.

This suggests that increasing sales volume alone is not sufficient; product-level profitability must also be considered.

### Finding 3: Loss-Making Subcategories

| Subcategory | Sales | Profit |
|---|---:|---:|
| Tables | $203,343.15 | -$16,881.72 |
| Bookcases | $114,036.42 | -$3,499.10 |
| Supplies | $44,184.59 | -$1,285.99 |

**Business Insight:**

Tables represents the largest absolute loss among the identified subcategories.

These products require further investigation into pricing, discounting, and operating costs.

### Finding 4: Discount Impact on Profitability

| Discount Level | Profit Margin |
|---|---:|
| 0% | 29.66% |
| 10% | 16.65% |
| 15% | 5.22% |
| 20% | 11.69% |
| 30% | -10.11% |
| 32% | -16.51% |
| 40% | -19.91% |
| 80% | -179.66% |

**Business Insight:**

Higher discount levels are associated with weaker profitability in the observed data.

Profit margins become negative at discount levels of 30% and above in the listed discount groups.

This indicates a need to investigate high-discount transactions and evaluate whether discounting policies are sustainable.

*Note: This is an observed association, not proof that discounts alone caused the losses.*

### Finding 5: Regional Performance

| Region | Sales | Profit | Profit Margin |
|---|---:|---:|---:|
| West | $727,828 | $108,547 | 14.91% |
| East | $679,419 | $92,414 | 13.60% |
| South | $381,172 | $45,495 | 11.94% |
| Central | $494,016 | $39,342 | 7.96% |

**Business Insight:**

The West region leads in both sales and profit.

The Central region has the lowest profit and profit margin despite generating more sales than the South region.

This indicates an opportunity to investigate regional differences in product mix, discounting, and operational performance.

### Finding 6: Returned Orders Analysis

| Metric | Value |
|---|---:|
| Total Orders | 4,981 |
| Returned Orders | 287 |
| Non-Returned Orders | 4,694 |
| Return Rate | 5.76% |
| Sales Associated with Returned Orders | $176,716.02 |

**Business Insight:**

Approximately 5.76% of orders were identified as returned.

The associated sales value provides an indication of the scale of transactions involving returned orders, but it should not be interpreted as the actual financial loss or refund amount.

Further investigation would require return reasons and refund information.

## 7. Business Recommendations

Based on the findings, the following actions could be investigated:

| Area | Recommendation |
|---|---|
| Furniture | Investigate low category profitability and review product-level pricing. |
| Tables | Examine costs, pricing, and discount practices for loss-making products. |
| Discounting | Review high-discount transactions and establish appropriate approval controls. |
| Central Region | Investigate the factors contributing to its lower profit margin. |
| Returns | Analyse return reasons and identify products with recurring return issues. |
| Technology | Study successful product and pricing patterns that contribute to stronger profitability. |

These recommendations are areas for further business investigation rather than proven causal solutions.

## 8. Power BI Dashboard

The project includes three dashboard pages covering executive performance, product profitability, discount impact, regional performance, and returns.

### Page 1 — Executive Overview

![Executive Overview](assets/executive-overview.png)

### Page 2 — Product & Discount Analysis

![Product and Discount Analysis](assets/product-discount-analysis.png)

### Page 3 — Regional & Returns Analysis

![Regional and Returns Analysis](assets/regional-returns-analysis.png)

## 9. Repository Structure

```text
Sales-Revenue-Performance-Analytics/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   ├── 01_Data_Cleaning.ipynb
│   └── 02_Exploratory_Data_Analysis.ipynb
│
├── sql/
│   └── Sales_Analysis.sql
│
├── powerbi/
│   └── Sales_Revenue_Performance_Dashboard.pbix
│
├── report/
│   └── Sales_Revenue_Performance_Analytics_Report.pdf
│
├── assets/
│   ├── executive-overview.png
│   ├── product-discount-analysis.png
│   └── regional-returns-analysis.png
│
└── README.md
```

*The structure above is illustrative. Update filenames to match the actual files in the repository.*

## 10. Limitations & Scope

- The dataset is simulated and does not represent an actual retailer.
- Comparable year-over-year sales and profit growth rates have not been calculated; therefore, this project does not establish whether revenue grew faster than profit.
- The dataset does not provide detailed product cost breakdowns.
- Return reasons and actual refund amounts are unavailable.
- Discount-profitability relationships are observational and do not establish causation.
- The final analysis uses a defined historical cutoff, and partial periods should not be compared directly with complete periods.

## 11. Conclusion

This project demonstrates how data analytics can help a retail business move beyond revenue-based performance measurement and develop a better understanding of profitability.

The analysis identifies strong-performing categories, loss-making subcategories, discount-related profitability concerns, regional performance gaps, and returned-order patterns.

By combining Python, SQL, and Power BI, the project demonstrates an end-to-end analytical workflow that connects data preparation and querying with business insights and actionable recommendations.

---

**Project Focus:** Data Analytics | Business Analysis | Retail Analytics | Profitability Analysis

**Tools:** Python | SQL | MySQL | Power BI | Pandas
