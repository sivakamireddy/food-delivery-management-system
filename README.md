# Food Delivery Management System

## Project Overview

This MySQL database project manages food orders between customers and restaurants. It includes customer, restaurant, menu, order, delivery partner, and payment data, along with queries for retrieving useful information.

## Database Tables

| Table | Description |
|---|---|
| `customers` | Customer details |
| `restaurants` | Restaurant information |
| `menu` | Food items, categories, and prices |
| `delivery_partners` | Delivery partner information |
| `orders` | Order details and statuses |
| `order_items` | Food items associated with each order |
| `payments` | Payment details and statuses |

## SQL Concepts

- Database and table creation
- Sample data insertion
- Primary and foreign keys
- `UNIQUE`, `NOT NULL`, `DEFAULT`, and `CHECK` constraints
- Filtering with `WHERE`
- Aggregate functions (`AVG`, `MAX`)
- `INNER JOIN`, subqueries, and column aliases

## Included Queries

1. Display all customers.
2. Display restaurants located in Hyderabad.
3. Find menu items costing more than ₹200.
4. Find the average price of all menu items.
5. Find the highest menu item price.
6. Display customer names with their order IDs.
7. Display customer name, restaurant name, and order amount.
8. Find menu items priced above the average menu price.

## Run the Project

1. Install MySQL.
2. Open `food_delivery.sql` in MySQL Workbench or another MySQL client.
3. Execute the statements in order to create the database, tables, sample data, and queries.

## Project Structure

```text
food-delivery-management-system/
├── food_delivery.sql
└── README.md
```

Developed as a SQL practice and learning project.
