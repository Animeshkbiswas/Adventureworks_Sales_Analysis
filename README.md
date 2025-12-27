# AdventureWorks Sales Analysis Dashboard

## Project Overview

This project demonstrates end-to-end data analysis workflow using SQL for data cleaning and transformation, followed by PowerBI for interactive data visualization. The analysis focuses on AdventureWorks bicycle and accessories sales data, providing insights into sales performance, customer behavior, and product trends.

## Dataset

**Source**: AdventureWorks Data Warehouse 2019 (AdventureWorksDW2019.bak)

The AdventureWorks dataset is a Microsoft sample database designed for SQL Server demonstrations and learning. This project uses the Data Warehouse version from 2019, which contains dimensional modeling structures ideal for business intelligence and analytics.

**Dataset Download**: [Microsoft SQL Server Samples - AdventureWorks](https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorksDW2019.bak)

**Note**: The original backup file (99 MB) is too large for GitHub upload. Download and restore it using SQL Server Management Studio (SSMS).

## Project Structure

### SQL Analysis (`adventureworks_sales_analysis.sql`)
- **Data Cleaning**: Selects and transforms relevant columns from source tables
- **Data Enrichment**: Joins dimension tables to create comprehensive views
- **Data Filtering**: Focuses analysis on recent 2-year period (2020-2021)
- **Output**: Four cleaned dimension/fact tables exported as CSV files:
  - `DimDate.csv` - Time dimension for trend analysis
  - `DimCustomer.csv` - Customer profiles with geographic information
  - `DimProduct.csv` - Product catalog with category hierarchy
  - `FactInternetSales.csv` - Sales transaction records

### PowerBI Dashboard (`adventureworks_dashboard.pbix`)
Interactive 3-page dashboard featuring:

#### Page 1: Sales Overview
- Key performance indicators (KPIs)
- Sales trends over time
- Revenue breakdowns by quarter and year
- High-level executive summary metrics

#### Page 2: Sales by Customer
- Customer segmentation analysis
- Top customers by revenue
- Geographic distribution of sales
- Customer demographic insights

#### Page 3: Sales by Product
- Product category performance
- Best-selling products
- Product line comparisons
- Product status analysis (Current vs. Outdated)

### Supporting Files
- `SalesBudget.xlsx` - Budget data for variance analysis
- `adventureworks_dashboard.pdf` - Static PDF export of dashboard

## Methodology

### Step 1: Data Preparation (SQL)
1. Restore AdventureWorksDW2019.bak database in SQL Server Management Studio
2. Execute SQL queries to clean and transform source tables
3. Export query results to CSV format for PowerBI import

### Step 2: Data Modeling (PowerBI)
1. Import CSV files and Excel budget file into PowerBI
2. Establish relationships between tables in the Data Model:
   - FactInternetSales (Fact table)
   - DimDate (Date dimension)
   - DimCustomer (Customer dimension)
   - DimProduct (Product dimension)
   - SalesBudget (Budget dimension)
3. Configure relationships with appropriate cardinality and filter direction

### Step 3: Data Transformation (Power Query)
1. Apply additional data transformations as needed:
   - Rename columns for user-friendliness
   - Change data types
   - Create calculated columns for metrics
   - Handle missing values and data quality issues

### Step 4: Visualization (PowerBI)
1. Design interactive dashboard pages
2. Create visualizations: charts, tables, maps, KPIs
3. Apply formatting and styling for professional presentation
4. Add filters and slicers for user interactivity
5. Export dashboard as PDF for static reporting

## Key SQL Techniques Demonstrated

- **SELECT statements** with column aliasing for readability
- **JOIN operations** (LEFT JOIN) to combine related tables
- **CASE statements** for data transformation
- **ISNULL function** for handling NULL values
- **Date functions** (YEAR, GETDATE, LEFT) for dynamic filtering
- **String concatenation** for creating derived fields
- **WHERE clauses** for data filtering
- **ORDER BY** for result sorting

## Business Insights

This analysis enables stakeholders to:
- Track sales performance trends over time
- Identify top-performing products and categories
- Understand customer demographics and purchasing patterns
- Compare actual sales against budget targets
- Make data-driven decisions for inventory and marketing strategies

## Tools & Technologies

- **SQL Server Management Studio (SSMS)** - Database querying and data extraction
- **Microsoft SQL Server** - Database engine
- **PowerBI Desktop** - Data modeling and visualization
- **Power Query** - Data transformation engine
- **Excel** - Additional data source and analysis

## Files in Repository

### Code Files
- `adventureworks_sales_analysis.sql` - Main SQL script with all queries

### Data Files
- `DimDate.csv` - Date dimension table
- `DimCustomer.csv` - Customer dimension table
- `DimProduct.csv` - Product dimension table
- `FactInternetSales.csv` - Sales fact table
- `SalesBudget.xlsx` - Budget data

### Visualization Files
- `adventureworks_dashboard.pbix` - PowerBI dashboard file
- `adventureworks_dashboard.pdf` - PDF export of dashboard

## Future Enhancements

Potential improvements for this project:
- Automated data refresh pipeline
- Advanced DAX calculations for more sophisticated metrics
- Integration with live data sources
- Additional visualizations (geographic maps, forecasting charts)
- Python automation for end-to-end ETL process
- Scheduled report generation and distribution

## Learning Outcomes

This project demonstrates proficiency in:
- SQL query writing and optimization
- Dimensional data modeling concepts
- Data cleaning and transformation techniques
- PowerBI dashboard development
- Business intelligence best practices
- Data visualization design principles

---

**Note**: This project uses publicly available sample data from Microsoft for educational and portfolio demonstration purposes.
