# Little Lemon Database Capstone Project

This repository contains my submission for the **Meta Database Engineer Capstone** project on Coursera.

## Project Structure
- `LittleLemonDB.sql` — MySQL schema (3NF normalized), sample data from `LittleLemon_data.xlsx`, and all 5 required stored procedures:
  - `GetMaxQuantity()`
  - `ManageBooking(booking_date, table_no)`
  - `AddBooking(booking_id, customer_id, booking_date, table_no)`
  - `UpdateBooking(booking_id, booking_date)`
  - `CancelBooking(booking_id)`
- `LittleLemonDB_ERD.png` — Entity-Relationship Diagram showing the normalized tables and foreign-key relationships.
- `little_lemon_client.py` — Python client (`mysql-connector-python`) connecting to `LittleLemonDB` and invoking all 5 stored procedures.

## Dataset Summary (`LittleLemon_data.xlsx`)
- **Total Records:** 21,000 orders
- **Normalized Tables:** `Customers`, `MenuItems`, `Menus`, `Bookings`, `Orders`

## Setup & Usage
1. Run `LittleLemonDB.sql` in **MySQL Workbench** or via CLI to create the database, tables, sample records, and stored procedures.
2. Update `DB_CONFIG["password"]` in `little_lemon_client.py` with your local MySQL password.
3. Run:
   ```bash
   python little_lemon_client.py
   ```
4. Connect **Tableau Desktop** to `LittleLemon_data.xlsx` (or `LittleLemonDB`) to open/build your dashboard worksheets.
