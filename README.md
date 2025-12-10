# SalesManagementProject


# Sales Management System - SQL Server

## Project Overview
This project is a **Sales Management System** implemented using **SQL Server**.  
It manages **Customers, Products, Inventory, Sales, and SaleLines** with features such as **triggers, views, stored procedures, and indexing** for optimized performance.

This project is designed for **learning SQL, database design, and automation** in a practical, hands-on way.

---

## Features

1. **Tables**
   - `Customers` – Stores customer details  
   - `Products` – Stores product information  
   - `Inventory` – Tracks stock of products  
   - `Sales` – Records sales transactions  
   - `SaleLines` – Records individual items in a sale  
   - `Users` – Simple authentication table for admin/staff

2. **Triggers**
   - `trg_UpdateInventory` – Automatically reduces inventory when a sale is recorded

3. **Views**
   - `vw_SalesReport` – Provides combined sales data including customer name, product, quantity, line total, and sale date

4. **Stored Procedures**
   - `sp_RecordSale` – Records a sale with multiple products automatically and calculates totals

5. **Indexing**
   - `idx_Sales_CustomerID` – Optimizes queries by customer  
   - `idx_Products_SKU` – Optimizes searches for products by SKU

6. **Sample Data**
   - Pre-populated tables for testing sales, products, and inventory

---

## SQL Scripts

| File | Description |
|------|-------------|
| `01_CreateTables.sql` | Create all main tables |
| `02_SampleData.sql` | Insert sample customers, products, and inventory |
| `03_Enhancements.sql` | Triggers, views, users table, indexing |
| `04_SaleProcedure.sql` | Stored procedure to record multiple product sales |

---

## How to Use

1. Open **SQL Server Management Studio (SSMS)**.  
2. Create a database named `Sales`.  
3. Run the scripts **in order**:
   1. `01_CreateTables.sql`  
   2. `02_SampleData.sql`  
   3. `03_Enhancements.sql`  
   4. `04_SaleProcedure.sql`  
4. Test functionality:
   - Insert sales → inventory updates automatically  
   - Query `vw_SalesReport` → view combined sales report  

---

## GitHub Repository
[Sales Management Project](https://github.com/<your-username>/SalesManagementProject)

---

## Skills Learned
- SQL Server database design and normalization  
- Triggers, Views, Stored Procedures  
- Indexing and query optimization  
- Database automation with triggers and procedures  
- Working with multiple related tables  

---

## Author
**Your Name** – Learning SQL and Database Management
