# D-Mart Sales Analysis

D-Mart sales and profit analysis using **Excel, SQL and Power BI**: data cleaning, 15 SQL queries and an interactive dashboard covering sales, profit, categories, stores and customers.

![Dashboard Screenshot](dashboard/dashboard_screenshot.png)

## Dashboard Demo

(Drag `dmart_dashboard_demo.mp4` here in the GitHub README editor)

---

## Problem Statement

A supermarket chain wants to understand where its money is made and lost. This project answers:

1. Which categories, products and stores bring the most sales and profit?
2. Which products or categories lose money because of heavy discounts?
3. When are sales highest (month, weekday, festival)?
4. How do customers pay, and who are the best customers?

## Dataset

The data is **synthetic** (generated for practice) and modelled on a D-Mart style supermarket. It covers Jan to Dec 2025.

| File | Rows | Description |
|---|---|---|
| `dmart_sales.csv` | 12,291 | Invoice lines: date, store, product, quantity, MRP, discount, GST, net amount, COGS, profit, payment mode |
| `dmart_products.csv` | 39 | Product, category, brand, MRP, cost price, GST rate |
| `dmart_stores.csv` | 8 | Store, city, state, opened year, area (sq ft) |
| `dmart_customers.csv` | 1,500 | Age group, gender, household size, member type |

**Scale:** 3,500 invoices, 8 stores, 7 cities, 11 categories, 1,355 active customers.

## Tools Used

- **Excel:** data cleaning, pivot tables
- **SQL (MySQL):** 15 analysis queries using joins, CTEs and window functions
- **Power BI:** dashboard with KPIs, charts and slicers (DAX measures)

## Project Steps

### 1. Data cleaning (Excel / Power Query)
- Filled blank `customer_id` values (about 100 lines) with `GUEST`, and excluded them from customer-level analysis.
- Filled blank `payment_mode` values (150 lines) with `Unknown`.
- Fixed percentage columns (`discount_pct`, `gst_rate_pct`) that showed 500% instead of 5%.
- Added year and month columns from the invoice date.

### 2. SQL analysis
15 queries covering `SELECT`, `GROUP BY`, `HAVING`, `CASE WHEN`, `JOIN`, subqueries, CTEs and window functions (`RANK`, `ROW_NUMBER`, `LAG`). See [`sql/dmart_queries.sql`](sql/dmart_queries.sql).

### 3. Power BI dashboard
- **KPI cards:** Total Customers, Total Invoices, Total Profit, Total Sales, Profit Margin %, Avg Invoice Value
- **Charts:** Profit by Month, Sales by City, Sales by Payment Mode, Profit Margin % by Category, Product table
- **Slicers:** City, Month, Category

Key DAX measures:
```
Total Sales     = SUM(dmart_sales[Net_Amount])
Total Profit    = SUM(dmart_sales[profit])
Profit Margin%  = DIVIDE([Total Profit], [Total Sales])
Total Customers = CALCULATE(DISTINCTCOUNT(dmart_sales[Customer_id]), dmart_sales[Customer_id] <> "GUEST")
```

## Key Insights

| KPI | Value |
|---|---|
| Total Sales | ₹43.9 lakh (4.39M) |
| Total Profit | ₹2.23 lakh (222.87K) |
| Profit Margin | 5.07% |
| Avg Invoice Value | ₹1,255 |

1. **Staples & Grains drive the business.** They bring in about 29% of sales with a healthy 9% margin.
2. **Household and Personal Care lose money.** Their margins are -4.1% and -3.3%, with discounts of 12 to 13%. Detergent Powder 4kg alone lost about ₹20,000, even though it sells well.
3. **Fruits & Vegetables and Apparel are the most profitable.** Margins are 24% and 17%, but they are only 11% of sales together, so there is room to grow them.
4. **October is the best month for sales but the worst for profit.** Sales peak at ₹4.56 lakh, but margin falls to 3.0% because of festive (Diwali) discounts.
5. **Weekends sell about 42% more per day** than weekdays.
6. **Bengaluru is the top city** (₹12.5 lakh, with two stores), more than double Chennai and Kolkata. Kolkata is the weakest at ₹3.4 lakh.
7. **UPI is the most used payment mode** (45% of sales), followed by cash (24%) and debit cards (19%).
8. **10 products sell at a loss**, mostly in Household, Personal Care and Beverages.

## Recommendations

- **Reduce discounts on Household and Personal Care** or renegotiate supplier prices, so popular products stop losing money.
- **Promote Fruits & Vegetables and Apparel** with better shelf placement, since they carry the best margins.
- **Cap festive discounts** in October to protect profit, while keeping stock high for the demand.
- **Increase staff and stock on weekends.**
- **Investigate Kolkata and Chennai** (store, product mix or location) before investing more there.
- **Keep UPI counters fast**, and keep cash lanes open.

## Repository Structure

```
dmart-sales-analysis/
├── README.md
├── data/        raw CSV files
├── excel/       cleaned workbook and Excel dashboard
├── sql/         dmart_queries.sql
└── dashboard/   Power BI file, screenshot and demo video
```

## 👨‍💻 Author
**JayanithinReddy**
GitHub: [@jayanithinreddy](https://github.com/jayanithinreddy)


Aspiring Data Analyst | Learning SQL, Power BI, Excel and Data Analytics.

⭐ If you found this project useful, consider giving it a star!
