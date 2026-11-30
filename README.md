
# Food Delivery Management System

## Project Overview
The Food Delivery Management System is a database project developed using MySQL to manage food orders between customers and restaurants.

It maintains customer details, restaurant information, menu items, orders, delivery partners, and payment information. The project demonstrates how relational databases can be used to organize data and retrieve meaningful information using SQL queries.

## Objectives
- Manage customer information.
- Maintain restaurant details and menu items.
- Store and track food orders.
- Manage delivery partner information.
- Maintain payment records and payment statuses.
- Retrieve useful information using SQL queries.

## Technologies Used
- MySQL
- SQL
- MySQL Workbench / MySQL Client

## Database Tables
The project contains the following seven tables:

| Table Name | Description |
|---|---|
| customers | Stores customer details |
| restaurants | Stores restaurant information |
| menu | Stores food items, categories, and prices |
| delivery_partners | Stores delivery partner information |
| orders | Stores order details and statuses |
| order_items | Stores food items associated with each order |
| payments | Stores payment details and statuses |

## SQL Concepts Used
- CREATE DATABASE and CREATE TABLE
- INSERT INTO
- Primary Keys
- Foreign Keys
- UNIQUE constraints
- NOT NULL constraints
- DEFAULT values
- CHECK constraints
- SELECT statements
- WHERE clause
- Aggregate functions (AVG, MAX)
- INNER JOIN
- Subqueries
- Column aliases

## Queries Implemented
1. Display all customers.
2. Display restaurants located in Hyderabad.
3. Find menu items costing more than ₹200.
4. Find the average price of all menu items.
5. Find the highest menu item price.
6. Display customer names with their order IDs.
7. Display customer name, restaurant name, and order amount.
8. Find menu items priced above the average menu price.

## Project Structure
food-delivery-management-system/
│
├── food_delivery.sql
└── README.md

## How to Run the Project
1. Install MySQL.
2. Open MySQL Workbench or MySQL Client.
3. Open the food_delivery.sql file.
4. Execute the SQL statements in order.
5. The database, tables, and sample data will be created.
6. Run the queries at the end of the file to view the results.

## Learning Outcomes
- Understanding relational database design.
- Creating tables and defining relationships.
- Working with primary keys and foreign keys.
- Applying SQL constraints.
- Retrieving and filtering data.
- Using joins and aggregate functions.
- Understanding subqueries.

## Project Author
Developed as a SQL practice and learning project.
