# \# Zomato Delivery Delay Analysis



\## Project Overview



This project focuses on analyzing food delivery operations to identify the key factors associated with delivery delays.



Using a dataset of 38,055 delivery records, the analysis explores how traffic density, weather conditions, delivery distance, time of day, and other operational factors relate to delivery time.



The project uses Python for data cleaning and preprocessing, MySQL for data storage and analysis, and Power BI for interactive visualization and reporting.



\### Project Objectives

\- Analyze delivery performance across different traffic conditions.

\- Understand the relationship between weather and delivery time.

\- Examine the impact of delivery distance on delivery duration.

\- Identify peak periods associated with longer delivery times.

\- Evaluate the impact of multiple delivery assignments.

\- Present findings through an interactive Power BI dashboard.













# \## Tools \& Technologies



| Tool | Purpose |

|---|---|

| Python | Data cleaning, preprocessing, handling missing values, and calculating delivery distances |

| Pandas \& NumPy | Data manipulation and numerical operations |

| MySQL | Data storage, querying, aggregation, and analysis |

| SQL | Joins, CTEs, subqueries, and window functions |

| Power BI | Interactive dashboards and data visualization |















# \## Project Workflow



\### 1. Data Collection

\- Obtained the Zomato Delivery Operations Analytics dataset from Kaggle.

\- Loaded the dataset containing 38,055 delivery records.



\### 2. Data Cleaning \& Preprocessing (Python)

\- Inspected the dataset for missing values and duplicate records.

\- Handled missing and invalid values.

\- Cleaned column names and standardized data formats.

\- Processed date and time columns.

\- Calculated delivery distances using the Haversine formula.

\- Investigated suspicious geographical coordinates and created a corrected distance column.



\### 3. Data Analysis (MySQL)

\- Imported the cleaned dataset into MySQL.

\- Used SQL queries to analyze delivery times across different operational factors.

\- Performed aggregations, grouping, filtering, joins, CTEs, and window-function analysis.

\- Identified patterns associated with delivery delays.



\### 4. Data Visualization (Power BI)

\- Connected Power BI to the MySQL database.

\- Created KPI cards to summarize delivery performance.

\- Developed interactive charts to analyze traffic, weather, distance, time of day, and other factors.

\- Added slicers to allow interactive exploration of the data.















# \## Dataset Information



\- \*\*Dataset Name:\*\* Zomato Delivery Operations Analytics Dataset

\- \*\*Source:\*\* Kaggle

\- \*\*Dataset Creator:\*\* saurabhbadole

\- \*\*Total Records:\*\* 38,055 delivery records

\- \*\*Data Type:\*\* Food delivery operational data



\### Important Dataset Features

\- Delivery person information

\- Order date and time

\- Weather conditions

\- Road traffic density

\- Restaurant and delivery location coordinates

\- Delivery distance

\- Vehicle type and condition

\- Multiple delivery assignments

\- Festival information

\- City information

\- Delivery time in minutes



**Dataset Availability:** The dataset is not included in this repository due to licensing considerations. You can access the original dataset through the [Kaggle link](https://www.kaggle.com/datasets/saurabhbadole/zomato-delivery-operations-analytics-dataset).












# \## Business Questions



This project aims to answer the following business questions:



1\. How does road traffic density affect average delivery time?

2\. Which weather conditions are associated with longer delivery times?

3\. Does delivery distance significantly influence delivery duration?

4\. Which time of day has the highest average delivery time?

5\. How do multiple delivery assignments affect delivery efficiency?

6\. Are festival days associated with increased delivery times?

7\. How does delivery performance vary across different cities?

8\. Does vehicle type or vehicle condition show any relationship with delivery time?

9\. Are there combinations of traffic and weather conditions that result in particularly long delivery times?















# \## Business Recommendations



Based on the analysis, the following operational improvements could be considered:



1\. \*\*Traffic Management:\*\* Consider allocating additional delivery time during heavy traffic periods and optimizing delivery routes.



2\. \*\*Weather Preparedness:\*\* Plan for possible delays during foggy and adverse weather conditions.



3\. \*\*Peak-Hour Planning:\*\* Ensure sufficient delivery partner availability during evening hours, when average delivery times are higher.



4\. \*\*Distance-Based Assignment:\*\* Consider delivery distance when assigning orders to delivery partners.



5\. \*\*Multiple Order Management:\*\* Review the number of simultaneous delivery assignments to avoid excessive delays.



6\. \*\*Festival Planning:\*\* Consider additional operational capacity during festivals, while collecting more data to validate the observed increase in delivery time.



These recommendations are based on observed patterns in the dataset and should be validated through operational testing.

















# \## Limitations \& Considerations



1\. \*\*Distance Calculation:\*\* The Haversine formula calculates straight-line distance, not actual road distance.



2\. \*\*Coordinate Corrections:\*\* A small number of records contained suspicious geographical coordinates. The corrected distance column was created after investigating 146 records with negative restaurant latitudes. These corrections should be treated as data-quality adjustments.



3\. \*\*Sample Size:\*\* Festival and Semi-Urban city records represent relatively small portions of the dataset. Their average delivery times should be interpreted cautiously.



4\. \*\*Observational Analysis:\*\* The analysis identifies relationships between operational factors and delivery time. It does not establish that these factors directly cause delays.



5\. \*\*Dataset Scope:\*\* Findings are based on the available dataset and may not represent all Zomato delivery operations or current business conditions.



















# \## Key Findings



The analysis of 38,055 food deliveries revealed several operational factors associated with delivery delays.



\### 1. Traffic Conditions

\- Deliveries under Jam traffic took an average of \*\*31.40 minutes\*\*.

\- Deliveries under Low traffic took an average of \*\*21.51 minutes\*\*.

\- This represents a difference of approximately \*\*9.89 minutes\*\*.



\### 2. Weather Conditions

\- Foggy weather recorded an average delivery time of \*\*29.22 minutes\*\*.

\- Sunny weather recorded the lowest average of \*\*22.18 minutes\*\*.

\- This indicates that weather conditions may influence delivery performance.



\### 3. Time of Day

\- Evening deliveries had the highest average delivery time at \*\*29.51 minutes\*\*.

\- Morning deliveries had the lowest average at \*\*21.69 minutes\*\*.

\- Evening and night deliveries together accounted for approximately \*\*75.9%\*\* of all deliveries.



\### 4. Delivery Distance

\- Long-distance deliveries took an average of \*\*30.08 minutes\*\*.

\- Medium-distance deliveries took \*\*24.61 minutes\*\*.

\- Short-distance deliveries took \*\*22.44 minutes\*\*.

\- Delivery distance showed a clear association with delivery time.



\### 5. Multiple Deliveries

\- Deliveries with no additional orders averaged \*\*23.14 minutes\*\*.

\- Deliveries involving two additional orders averaged \*\*40.47 minutes\*\*.

\- Deliveries involving three additional orders averaged \*\*47.88 minutes\*\*.



\### 6. Festival Impact

\- Festival deliveries averaged \*\*45.50 minutes\*\*.

\- Non-festival deliveries averaged \*\*26.19 minutes\*\*.

\- Festival deliveries represented a relatively small portion of the dataset, so this finding should be interpreted cautiously.



\### Overall Conclusion

Traffic congestion, weather conditions, delivery distance, time of day, and multiple-order assignments are important factors associated with food delivery delays. These findings can help identify operational challenges and areas where delivery efficiency could be improved.











# \## Conclusion



This project provided an opportunity to apply practical data analytics skills to a real-world food delivery operations dataset.



Using Python, MySQL, and Power BI, I cleaned and analyzed 38,055 delivery records and developed an interactive dashboard to explore factors associated with delivery delays.



The analysis highlighted important patterns related to traffic congestion, weather conditions, delivery distance, peak hours, and multiple delivery assignments.



This project strengthened my skills in data cleaning, SQL-based analysis, data visualization, and translating analytical findings into business recommendations.





# 

