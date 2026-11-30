# Customer and Order Analysis with SQL

This project uses SQL Server to explore how customer records, orders, and order line items relate to one another. The queries bring together customer names and countries, purchased products and prices, and order statuses.

## Tables Used

| Table | Data used in the queries |
| --- | --- |
| `dbo.Customers` | Customer ID, full name, email, and country |
| `dbo.Orders` | Order ID and order status |
| `dbo.OrderDetails` | Order ID, product name, and price |

## Business Questions

1. **Which products did customers purchase, and what were the listed prices?**  
   Displays the customer’s name and country alongside the product name and price.

2. **Which customers have completed orders?**  
   Displays customer details for orders with a status of `Completed`.

3. **What products, prices, and order statuses are associated with each customer?**  
   Combines customer information, product details, and order status in one result.

## SQL Skills Demonstrated

- Using `INNER JOIN` to combine records from multiple tables
- Using table aliases to qualify column names
- Selecting specific columns for each business question
- Filtering completed orders with a `WHERE` clause

## Project File

- [View the SQL queries](./customer-order-analysis.sql)

## How to Run

Open `customer-order-analysis.sql` in SQL Server Management Studio. Select the database containing the three tables and run each query individually.
