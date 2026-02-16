📘 Overview
This project represents a comprehensive Banking Management System designed and implemented using both Oracle SQL (PL/SQL) and Microsoft SQL Server (T-SQL). It models a robust financial infrastructure that stores information about branches, staff, diverse account types, and automated transaction processing.
+2

The delivery includes:


Database Schema (DDL): Optimized scripts for both Oracle and MSSQL.


Sample Data (DML): Rich datasets for testing business logic.


Advanced Procedural Logic: Implementation of Triggers and Stored Procedures in two dialects.


Visual Schema Diagram: A verified ERD (Diagram.png).

This repository demonstrates advanced SQL skills: multi-dialect relational design, referential integrity, and procedural automation for banking business rules.

🧩 Sample Data Included (high level)
The system is populated with a diverse dataset for realistic simulations:


Locations: Major Polish cities (Warsaw, Krakow, Gdansk) and countries.


Organization: 2 bank branches and 3 employees with specific roles (Manager, Loan Officer).


Customers: Records with tier levels (Premium, Private), annual income tracking, and assigned managers.


Financial Products: 3 account types (Checking, Savings, Business), 4 accounts, and associated credit cards.
+2


Lending & Ledger: Sample loans (Mortgage, Personal) and transaction history (Salary deposits, Transfers).
+2

🧱 Database Structure (11 Core Tables)
The schema consists of 11 normalized tables designed to handle complex relational dependencies:


countries — Top-level geographic data.


cities — Urban centers linked to countries.


addresses — Specific building and street data.


branches — Physical bank locations linked to addresses.


employees — Staff records assigned to branches.


customers — CRM data including tiers and primary employee assignment.


account_types — Definitions for account categories and interest rates.


accounts — Customer bank accounts with real-time balance tracking.
+1


cards — Debit/Credit card details linked to specific accounts.


loans — Credit records approved by employees.
+1


transactions — The central ledger recording all money movements.
(Note: loan_payments is included for granular tracking of loan installments).
+3

⚙️ Advanced Procedural Features
The project highlights the implementation of identical business logic across two different SQL dialects:

📈 Automated Processing

ApplyMonthlyInterest (Stored Procedure): Utilizes cursors to scan active 'Savings' accounts and automatically apply interest based on the account_types table.


MakeTransfer (Stored Procedure): Handles secure money transfers with explicit transaction control (COMMIT/ROLLBACK) to ensure data integrity.

🛡️ Real-time Triggers

trg_CheckBalance: Prevents overdrawing by validating account balances before processing any transaction.


trg_UpdateLoanStatus: Automatically closes loans (marks as 'Paid Off') when the sum of payments reaches the principal amount.

⚙️ How to Run (recommended order)
Choose your environment: Oracle_Version/ or MSSQL_Version/.
+1

Run DDL.sql to create the 11 tables and enforce all FK constraints.

Run DML.sql to populate the tables.

Run the procedural scripts (PL-SQL.sql or TSQL.sql) to enable the automation logic.

Use the provided TEST CODE section at the bottom of the procedural files to verify system behavior.

⚠️ Notes & Caveats

Dialect Differences: Oracle uses VARCHAR2 and SYSDATE, while MSSQL uses VARCHAR and GETDATE().


Sequence vs Identity: Transaction IDs are managed via SEQUENCES in Oracle and IDENTITY (or manual calculation) in MSSQL.
+1

📁 Files in this Repository

Oracle_Version/: PL-SQL specific implementation.


MSSQL_Version/: T-SQL specific implementation.


Diagram.png: The final verified ERD.


Requirements.txt: Business rules and project scope.

👨‍🎓 Author
Fatih Ulucan SBD Final Project - PJATK Warsaw