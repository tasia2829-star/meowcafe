# meowcafe
A database management system developed for an academic project using  SQL
markdown
# meowcafe
A relational database management system developed for an academic project using SQL to manage daily cafe operations, table reservations, menu items, orders, billing, and customer reviews.

## Database Overview
* **Database Name:** `meowcafe`
* **Database Engine:** MySQL / MariaDB (InnoDB)
* **Management Tool:** phpMyAdmin (XAMPP)
* **SQL Dump File:** `meowcafe (4).sql`

## Database Schema (7 Tables)
The database consists of 7 normalized tables containing 118 sample records:

* **`bill`** *(20 rows)* – Stores payment receipts, billing amounts, and transaction details.
* **`customer`** *(20 rows)* – Tracks customer profiles and contact information.
* **`dining table`** *(10 rows)* – Manages cafe table numbers, seating capacity, and availability.
* **`dishes`** *(21 rows)* – Lists food and beverage menu items, categories, and prices.
* **`order`** *(20 rows)* – Records customer food/drink orders linked to tables and staff.
* **`review`** *(7 rows)* – Captures customer feedback and ratings.
* **`staff`** *(20 rows)* – Stores employee records, roles, and shift details.

## How to Run
1. Download `meowcafe (4).sql` from this repository.
2. Start **Apache** and **MySQL** in **XAMPP Control Panel** and open **phpMyAdmin** (`http://localhost/phpmyadmin`).
3. Click **New** on the left sidebar and create a database named `meowcafe`.
4. Select the `meowcafe` database, go to the **Import** tab at the top, choose `meowcafe (4).sql`, and click **Import** (or **Go**) at the bottom.
