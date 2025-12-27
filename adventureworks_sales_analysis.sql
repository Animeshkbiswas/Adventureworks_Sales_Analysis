/*
================================================================================
ADVENTUREWORKS SALES DATA ANALYSIS - SQL QUERIES
================================================================================

Project Overview:
This script performs data cleaning and transformation on the AdventureWorks
Data Warehouse 2019 dataset to prepare dimension and fact tables for PowerBI
visualization and analysis.

Dataset Information:
- Source: AdventureWorksDW2019 (Data Warehouse version 2019)
- Database Type: Microsoft SQL Server
- Dataset Source: https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure?view=sql-server-ver15&tabs=ssms

Project Objective:
Transform raw data into clean, analysis-ready tables by:
1. Selecting relevant columns for business analysis
2. Joining related tables to enrich data context
3. Applying data cleaning and formatting techniques
4. Filtering data to focus on recent periods (last 2 years)
5. Exporting results for PowerBI dashboard creation

================================================================================
*/

-- ============================================================================
-- QUERY 1: DATE DIMENSION TABLE PREPARATION
-- ============================================================================
-- Purpose: Extract and format date-related fields for time-series analysis
-- Filter: Last 2 years of data (2020 onwards)
-- Output: Cleaned date dimension with readable formats

SELECT
    [DateKey],
    [FullDateAlternateKey] AS [Date],
    [EnglishDayNameOfWeek] AS [Day],
    [EnglishMonthName] AS [Month],
    LEFT([EnglishMonthName], 3) AS [MonthShort],  -- Abbreviated month for compact charts
    [MonthNumberOfYear] AS [MonthNo],
    [CalendarQuarter] AS [Quarter],
    [CalendarYear] AS [Year]
FROM [AdventureWorksDW2019].[dbo].[DimDate]
WHERE [CalendarYear] >= 2020
ORDER BY [Date];


-- ============================================================================
-- QUERY 2: CUSTOMER DIMENSION TABLE PREPARATION
-- ============================================================================
-- Purpose: Create comprehensive customer profile by joining customer and geography data
-- Joins: DimCustomer + DimGeography (LEFT JOIN to preserve all customers)
-- Output: Customer dimension with demographic and location information

SELECT
    cust.[CustomerKey],
    cust.[FirstName],
    cust.[LastName],
    cust.[FirstName] + ' ' + cust.[LastName] AS [FullName],
    CASE 
        WHEN cust.[Gender] = 'M' THEN 'Male'
        WHEN cust.[Gender] = 'F' THEN 'Female'
        ELSE cust.[Gender]
    END AS [Gender],
    cust.[DateFirstPurchase],
    geo.[City] AS [CustomerCity]
FROM [AdventureWorksDW2019].[dbo].[DimCustomer] AS cust
    LEFT JOIN [AdventureWorksDW2019].[dbo].[DimGeography] AS geo 
        ON geo.[GeographyKey] = cust.[GeographyKey]
ORDER BY cust.[CustomerKey];


-- ============================================================================
-- QUERY 3: PRODUCT DIMENSION TABLE PREPARATION
-- ============================================================================
-- Purpose: Build complete product catalog with category hierarchy
-- Joins: DimProduct + DimProductSubcategory + DimProductCategory
-- Data Quality: Handle NULL status values by marking as 'Outdated'
-- Output: Product dimension with full category information

SELECT
    pro.[ProductKey],
    pro.[ProductAlternateKey],
    pro.[EnglishProductName] AS [ProductName],
    prosub.[EnglishProductSubcategoryName] AS [ProductSubcategory],
    procat.[EnglishProductCategoryName] AS [ProductCategory],
    pro.[Color] AS [ProductColor],
    pro.[Size] AS [ProductSize],
    pro.[ProductLine],
    pro.[ModelName] AS [ProductModelName],
    pro.[EnglishDescription] AS [ProductDescription],
    ISNULL(pro.[Status], 'Outdated') AS [ProductStatus]  -- Convert NULL status to 'Outdated'
FROM [AdventureWorksDW2019].[dbo].[DimProduct] AS pro
    LEFT JOIN [AdventureWorksDW2019].[dbo].[DimProductSubcategory] AS prosub 
        ON prosub.[ProductSubcategoryKey] = pro.[ProductSubcategoryKey]
    LEFT JOIN [AdventureWorksDW2019].[dbo].[DimProductCategory] AS procat 
        ON prosub.[ProductCategoryKey] = procat.[ProductCategoryKey]
ORDER BY pro.[ProductKey];

/*
Note on Product Status:
The Status column contains 'Current' for active products and NULL for discontinued products.
Using ISNULL function to standardize NULL values as 'Outdated' for better clarity in analysis.
*/


-- ============================================================================
-- QUERY 4: INTERNET SALES FACT TABLE PREPARATION
-- ============================================================================
-- Purpose: Extract sales transaction data for recent periods
-- Filter: Last 2 years using dynamic date calculation
-- Output: Cleaned fact table with key sales metrics and foreign keys

SELECT
    [ProductKey],
    [OrderDateKey],
    [DueDateKey],
    [ShipDateKey],
    [CustomerKey],
    [SalesOrderNumber],
    [SalesAmount]
FROM [AdventureWorksDW2019].[dbo].[FactInternetSales]
WHERE LEFT([OrderDateKey], 4) >= YEAR(GETDATE()) - 2  -- Dynamic filtering for last 2 years
ORDER BY [OrderDateKey];

/*
Date Filtering Logic:
- OrderDateKey is stored as YYYYMMDD format (e.g., 20201225)
- LEFT(OrderDateKey, 4) extracts the year portion
- YEAR(GETDATE()) - 2 dynamically calculates 2 years prior to current year
- This ensures queries remain current without manual date updates
*/

-- ============================================================================
-- END OF SCRIPT
-- ============================================================================

