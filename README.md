# Mint-Classics-inventory-analysis
SQL analysis of the Mint Classics database to find inventory inefficiencies and decide whether Warehouse D (South) can be closed.


# Mint Classics: Inventory & Warehouse Optimization (SQL)

An end-to-end SQL analysis of the Mint Classics Company database (a retailer of
classic model cars and vehicles) to find inventory inefficiencies and evaluate
whether a storage warehouse can be closed.

## Business Problem
Mint Classics stores inventory across four warehouses and is considering closing
one to cut costs. The goal is to analyse inventory levels, sales and capacity
to recommend which warehouse (if any) can be closed without hurting service.

## Tables Used
| Table | Purpose |
|---|---|
| `warehouses` | Warehouse code, name and % capacity used |
| `products` | Product details, product line, stock quantity and warehouse |
| `productlines` | Product line categories |
| `orderdetails` | Quantity ordered per product (sales volume) |

## Key Questions Answered
1. How many warehouses and product lines exist?
2. Which products sell the most units overall?
3. How many products and how much stock sit in each warehouse?
4. Which product lines are stored in which warehouse?
5. What share of total inventory does each warehouse hold?
6. How does each warehouse's inventory compare with its sales?
7. Which products are slow-moving or never sold?
8. How much spare capacity does each warehouse have?
9. How many products does Warehouse D hold and how well do they sell?
10. How much stock does D hold relative to what it sells (inventory-to-sales ratio)?
11. If D is closed, can Warehouse C absorb D's inventory?

## SQL Techniques Used
- Aggregations (`SUM`, `COUNT`) with `GROUP BY`
- `JOIN` and `LEFT JOIN` across tables
- Subqueries (percentage of total, pre-aggregated sales)
- `COALESCE` and `NULLIF` for null and divide-by-zero handling
- `ROUND` and calculated metrics (inventory share, inventory-to-sales ratio,
  estimated and available capacity)

## Method Highlights
- **Inventory share:** warehouse stock / total stock x 100
- **Inventory-to-sales ratio:** total stock / total units sold (higher = more
  overstock)
- **Estimated capacity:** current inventory / (warehousePctCap / 100)
- **Available capacity:** estimated capacity - current inventory
- **Closure test:** compares Warehouse C's available capacity with Warehouse D's
  total inventory

## Key Findings
> Fill in the numbers from your query results:
- Warehouse D holds **__%** of total inventory but contributes **__%** of units sold
- Warehouse D's inventory-to-sales ratio is **__**, compared with **__** for the others
- Warehouse C has **__** units of spare capacity vs. D's **__** units of stock
- Slow-moving products are concentrated in: **__**

## Recommendation
Close Warehouse D (South) and redistribute its stock, based on its inventory
footprint and revenue contribution. (Add the supporting numbers and any
what-if scenario here, or link to the full report.)

## How to Run
1. Load the Mint Classics database into MySQL (or your SQL engine)
2. Open `sql/Final_Project_SQL.sql`
3. Run the queries in order. Each is commented with the question it answers.

