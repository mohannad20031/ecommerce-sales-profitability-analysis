# E-Commerce Sales & Profitability Analysis

SQL portfolio project analyzing a synthetic Canadian e-commerce database to identify the main drivers of sales and product profitability, compare high-demand products with their margins, and surface business opportunities for further investigation.

## Executive Summary

This project uses MySQL to analyze **5,000 customers, 25,000 orders, 200 products, and 63,398 order-item records**.

The analysis focuses on geographic performance, product demand, category profitability, customer segments, and product-level unit economics. The goal is not only to report rankings, but to use SQL to move from an initial finding to a deeper business question and a defensible recommendation.

### Main Findings

- **Ontario** generated the highest product profit at approximately **$2.63M** and also had the highest completed sales volume at **48,299 units**.
- **Office** was the most profitable category at approximately **$2.23M**, followed by **Electronics** at approximately **$1.74M**.
- **Product 35 — EchoWave Plus Smart Home 135** was the highest-demand product with **5,025 completed units sold**, but its **27.94% profit margin** was about **8.5–12.7 percentage points lower** than the other high-demand products used in the comparison.
- **Product 69 — MapleLiving Lite Small Appliances 169** generated approximately **$161.23 profit per unit** but sold only **117 units**, compared with an average of roughly **604 completed units per product**.
- Consumer customers generated the most total product profit, but approximately **$105.7K** in profit came from customers with missing segment information.

## Business Problem

The company wants to better understand **what is driving sales and profitability** and identify areas where business performance could potentially be improved.

The investigation focuses on questions such as:

- Which provinces and product categories contribute the most profit?
- Which products have the highest and lowest demand?
- Are the highest-demand products also highly profitable?
- Which products generate the most profit per unit?
- Are there highly profitable products with relatively low sales volume?
- Which customer segments contribute the most profit?
- Are there data-quality issues that limit the analysis?

## Dataset

The project uses a **synthetic dataset designed to resemble a realistic Canadian e-commerce business**.

| Table | Rows | Description |
|---|---:|---|
| `customers` | 5,000 | Customer identity, location, segment, and signup information |
| `orders` | 25,000 | Order date, customer, sales channel, payment method, shipping cost, and status |
| `order_items` | 63,398 | Products purchased, quantity, unit price, and discount |
| `products` | 200 | Product name, category, subcategory, cost, and supplier |
| `regions` | 13 | Canadian province and regional mapping |

### Data Model

```text
regions
   |
   | region_id
   v
customers
   |
   | customer_id
   v
orders
   |
   | order_id
   v
order_items
   |
   | product_id
   v
products
```

## Analysis Approach

For sales and profitability analysis, only orders with `order_status = 'Completed'` were treated as realized sales.

Product-level gross profit was calculated as:

```text
Profit = (Unit Price × (1 - Discount) - Product Cost) × Quantity
```

The analysis began with basic data profiling and then moved into geographic, product, category, customer, and customer-segment performance. Interesting findings were investigated further rather than treated as final conclusions.

## Key Findings

### 1. Ontario Leads Both Profit and Sales Volume

Ontario generated approximately **$2,625,998 in product profit** and **48,299 completed units sold**, making it the strongest province by both measures.

Quebec and British Columbia ranked second and third in total product profit.

### 2. Office and Electronics Drive Category Profitability

The most profitable categories were:

| Rank | Category | Product Profit |
|---:|---|---:|
| 1 | Office | ~$2.23M |
| 2 | Electronics | ~$1.74M |
| 3 | Home & Kitchen | ~$960K |

Beauty & Personal Care generated the lowest category profit at approximately **$178K**.

### 3. Product 35 Has High Demand but a Weaker Margin

**Product 35 — EchoWave Plus Smart Home 135** sold **5,025 completed units**, the highest volume of any product.

Its unit economics were approximately:

- Average profit per unit: **$14.00**
- Markup on cost: **38.78%**
- Profit margin: **27.94%**

Its profit margin was approximately **8.5–12.7 percentage points lower** than the other high-demand products in the comparison.

This makes Product 35 a useful candidate for a pricing, discount, or sourcing-cost review because even a modest improvement in unit economics could have a meaningful effect at its current sales volume.

### 4. Product 69 Has Strong Unit Profitability but Low Demand

**Product 69 — MapleLiving Lite Small Appliances 169** generated approximately **$161.23 in profit per unit**, placing it among the strongest products by this metric.

However, it sold only **117 completed units**, compared with an average of approximately **604 units per product**.

This does not prove that additional promotion would increase demand, but it identifies Product 69 as a strong candidate for further investigation into why sales volume is low.

### 5. Customer Segment Data Contains a Small Quality Gap

Product profit by customer segment was approximately:

| Segment | Product Profit |
|---|---:|
| Consumer | ~$2.44M |
| Business | ~$2.12M |
| Corporate | ~$1.90M |
| Unknown | ~$105.7K |

The profit attributed to customers with missing segment information shows that incomplete classification can reduce the precision of segment-level analysis.

## Recommendations

**Review Product 35's unit economics.** Investigate whether pricing, discounting, or sourcing costs can be improved without materially reducing its strong demand.

**Investigate Product 69's low sales volume.** Determine whether the issue is visibility, positioning, price, availability, or naturally limited demand before considering additional promotion.

**Improve customer-segment completeness.** Reducing missing segment values would make future customer-level and segment-level profitability analysis more reliable.

## SQL Skills Demonstrated

- Multi-table `JOIN` and `LEFT JOIN`
- `WHERE` filtering
- `GROUP BY` and `ORDER BY`
- `SUM()`, `AVG()`, and `COUNT()`
- `ROUND()`
- Common Table Expressions (`WITH`)
- Aggregate business calculations
- Profit, markup, and margin analysis
- Data-quality investigation
- Translating SQL results into business recommendations

## Repository Contents

| File | Purpose |
|---|---|
| [`schema.sql`](schema.sql) | Creates the database tables and relationships |
| [`analysis.sql`](analysis.sql) | Contains the SQL queries used for the investigation |
| [`customers.csv`](customers.csv) | Customer data |
| [`orders.csv`](orders.csv) | Order-level data |
| [`order_items.csv`](order_items.csv) | Order-item transaction data |
| [`products.csv`](products.csv) | Product and cost data |
| [`regions.csv`](regions.csv) | Province and region mapping |

## How to Reproduce the Analysis

1. Create a MySQL database.
2. Run [`schema.sql`](schema.sql) to create the tables.
3. Import the CSV files in this order: `regions.csv`, `customers.csv`, `products.csv`, `orders.csv`, `order_items.csv`.
4. Run [`analysis.sql`](analysis.sql) in MySQL Workbench.

## Limitations

- The dataset is synthetic and was created for portfolio and analytical practice.
- The primary profit metric is **product-level gross profit**, not full company net profit.
- Shipping, marketing, labor, payment-processing fees, taxes, warehouse costs, and other operating expenses are not deducted from the main profit calculation.
- The analysis identifies patterns and business opportunities, but it does not prove that actions such as raising prices or increasing promotion would necessarily improve profitability.

## Conclusion

This project demonstrates an end-to-end SQL investigation of an e-commerce business problem. Rather than stopping at basic rankings, the analysis compares demand with profitability, investigates unusual product performance, identifies a data-quality issue, and translates the results into practical areas for management to examine further.
