ZOMATO DELIVERY ANALYTICS - SQL FILES
=====================================

DATABASE
--------
Database: zomato_analysis
Table: deliveries

RECOMMENDED RUN ORDER
---------------------
1. 00_Setup_and_Data_Overview.sql
2. 01_Overall_and_Core_Factor_Analysis.sql
3. 02_Delivery_Partner_Analysis.sql
4. 03_Vehicle_Festival_and_City_Analysis.sql
5. 04_Combined_Business_Analysis.sql
6. 05_Advanced_SQL_Window_Functions.sql

HOW TO OPEN
-----------
MySQL Workbench:
1. Open MySQL Workbench and connect to your MySQL server.
2. Choose File > Open SQL Script.
3. Select one of the .sql files.
4. Review the statements and run the selected query or the script.

VS Code:
1. Install a MySQL extension and configure a connection to your MySQL server.
2. Open the .sql file.
3. Select the query or script and execute it using the extension.

IMPORTANT NOTES
---------------
- These files assume that the database and deliveries table already exist.
- The optional CSV import example in the setup file is commented out.
- The column `Time_taken (min)` contains spaces and parentheses, so it must
  be enclosed in backticks.
- The dataset uses the city spelling `Metropolitian`; the scripts preserve it.
- The distance column is calculated from coordinates. Validate outliers,
  especially the unusually high average distance in the Long tier.
- Semi-Urban has a much smaller sample size than the other cities.
- SQL findings show associations and should not automatically be described
  as causal relationships.
- Review the actual results on your own database before publishing claims.
