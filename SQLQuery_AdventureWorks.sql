-- Use AdventureWorks Data Warehouse database
USE AdventureWorksDW2022;
GO


-- Total Amount by Account
SELECT a.AccountDescription, SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimAccount a ON f.AccountKey = a.AccountKey
GROUP BY a.AccountDescription
ORDER BY TotalAmount DESC;
GO


-- Total Amount by Department Group
SELECT d.DepartmentGroupName, SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimDepartmentGroup d 
    ON f.DepartmentGroupKey = d.DepartmentGroupKey
GROUP BY d.DepartmentGroupName
ORDER BY TotalAmount DESC;
GO


-- Total Amount by Organization
SELECT o.OrganizationName, SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimOrganization o 
    ON f.OrganizationKey = o.OrganizationKey
GROUP BY o.OrganizationName
ORDER BY TotalAmount DESC;
GO


-- Total Amount by Scenario (Actual, Budget, Forecast)
SELECT s.ScenarioName, SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimScenario s 
    ON f.ScenarioKey = s.ScenarioKey
GROUP BY s.ScenarioName
ORDER BY TotalAmount DESC;
GO


-- Monthly Amount Trend by Year and Month
SELECT d.CalendarYear,
       d.MonthNumberOfYear,
       SUM(f.Amount) AS MonthlyAmount
FROM dbo.FactFinance f
JOIN dbo.DimDate d 
    ON f.DateKey = d.DateKey
GROUP BY d.CalendarYear, d.MonthNumberOfYear
ORDER BY d.CalendarYear, d.MonthNumberOfYear;
GO


-- Transaction Count by Account
SELECT a.AccountDescription, COUNT(*) AS TransactionCount
FROM dbo.FactFinance f
JOIN dbo.DimAccount a 
    ON f.AccountKey = a.AccountKey
GROUP BY a.AccountDescription
ORDER BY TransactionCount DESC;
GO


-- Transaction Count by Department Group
SELECT d.DepartmentGroupName, COUNT(*) AS TransactionCount
FROM dbo.FactFinance f
JOIN dbo.DimDepartmentGroup d 
    ON f.DepartmentGroupKey = d.DepartmentGroupKey
GROUP BY d.DepartmentGroupName
ORDER BY TransactionCount DESC;
GO


-- Transaction Count by Scenario
SELECT s.ScenarioName, COUNT(*) AS TransactionCount
FROM dbo.FactFinance f
JOIN dbo.DimScenario s 
    ON f.ScenarioKey = s.ScenarioKey
GROUP BY s.ScenarioName
ORDER BY TransactionCount DESC;
GO


-- High Value Transactions (Amount > 10000)
SELECT f.FinanceKey,
       f.Amount,
       a.AccountDescription
FROM dbo.FactFinance f
JOIN dbo.DimAccount a 
    ON f.AccountKey = a.AccountKey
WHERE f.Amount > 10000
ORDER BY f.Amount DESC;
GO


-- Monthly Transactions for Year 2025
SELECT f.FinanceKey,
       f.Amount,
       d.CalendarYear,
       d.MonthNumberOfYear
FROM dbo.FactFinance f
JOIN dbo.DimDate d 
    ON f.DateKey = d.DateKey
WHERE d.CalendarYear = 2025
ORDER BY d.MonthNumberOfYear;
GO


-- All Transactions for a Specific Account
SELECT *
FROM dbo.FactFinance
WHERE AccountKey = 101;
GO


-- Top 5 Accounts by Highest Total Amount
SELECT TOP 5
       a.AccountDescription,
       SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimAccount a 
    ON f.AccountKey = a.AccountKey
GROUP BY a.AccountDescription
ORDER BY TotalAmount DESC;
GO


-- Top 5 Accounts by Lowest Total Amount
SELECT TOP 5
       a.AccountDescription,
       SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimAccount a 
    ON f.AccountKey = a.AccountKey
GROUP BY a.AccountDescription
ORDER BY TotalAmount ASC;
GO


-- Top 3 Department Groups by Total Amount
SELECT TOP 3
       d.DepartmentGroupName,
       SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimDepartmentGroup d 
    ON f.DepartmentGroupKey = d.DepartmentGroupKey
GROUP BY d.DepartmentGroupName
ORDER BY TotalAmount DESC;
GO


-- Top 3 Scenarios by Total Amount
SELECT TOP 3
       s.ScenarioName,
       SUM(f.Amount) AS TotalAmount
FROM dbo.FactFinance f
JOIN dbo.DimScenario s 
    ON f.ScenarioKey = s.ScenarioKey
GROUP BY s.ScenarioName
ORDER BY TotalAmount DESC;
GO
