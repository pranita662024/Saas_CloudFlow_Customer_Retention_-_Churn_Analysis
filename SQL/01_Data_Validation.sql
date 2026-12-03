
-- =============================================
-- PROJECT: CloudFlow SaaS Churn Analysis
-- FILE: 02_Data_Validation.sql
-- PURPOSE: Validate data quality across all tables
-- =============================================

USE CloudFlow;
GO


-- =============================================
-- 1. DUPLICATE PRIMARY KEY CHECK
-- Checks whether primary key IDs are duplicated.
-- =============================================

SELECT 'Customers' AS Table_Name,
       COUNT(*) - COUNT(DISTINCT Customer_ID) AS Duplicate_IDs
FROM Customers

UNION ALL
SELECT 'Marketing_Campaigns',
       COUNT(*) - COUNT(DISTINCT Campaign_ID)
FROM Marketing_Campaigns

UNION ALL
SELECT 'Subscriptions',
       COUNT(*) - COUNT(DISTINCT Subscription_ID)
FROM Subscriptions

UNION ALL
SELECT 'Payments',
       COUNT(*) - COUNT(DISTINCT Payment_ID)
FROM Payments

UNION ALL
SELECT 'Support_Tickets',
       COUNT(*) - COUNT(DISTINCT Ticket_ID)
FROM Support_Tickets

UNION ALL
SELECT 'Subscription_Events',
       COUNT(*) - COUNT(DISTINCT Event_ID)
FROM Subscription_Events

UNION ALL
SELECT 'Campaign_Interactions',
       COUNT(*) - COUNT(DISTINCT Interaction_ID)
FROM Campaign_Interactions

UNION ALL
SELECT 'Product_Usage',
       COUNT(*) - COUNT(DISTINCT Usage_ID)
FROM Product_Usage;
GO


-- =============================================
-- 2. NULL PRIMARY KEY CHECK
-- Checks whether primary key columns contain NULLs.
-- =============================================

SELECT 'Customers' AS Table_Name,
       COUNT(*) AS Null_IDs
FROM Customers WHERE Customer_ID IS NULL

UNION ALL
SELECT 'Marketing_Campaigns', COUNT(*)
FROM Marketing_Campaigns WHERE Campaign_ID IS NULL

UNION ALL
SELECT 'Subscriptions', COUNT(*)
FROM Subscriptions WHERE Subscription_ID IS NULL

UNION ALL
SELECT 'Payments', COUNT(*)
FROM Payments WHERE Payment_ID IS NULL

UNION ALL
SELECT 'Support_Tickets', COUNT(*)
FROM Support_Tickets WHERE Ticket_ID IS NULL

UNION ALL
SELECT 'Subscription_Events', COUNT(*)
FROM Subscription_Events WHERE Event_ID IS NULL

UNION ALL
SELECT 'Campaign_Interactions', COUNT(*)
FROM Campaign_Interactions WHERE Interaction_ID IS NULL

UNION ALL
SELECT 'Product_Usage', COUNT(*)
FROM Product_Usage WHERE Usage_ID IS NULL;
GO


-- =============================================
-- 3. IMPORTANT BUSINESS COLUMN NULL CHECK
-- Identifies missing values in important columns.
-- Some NULLs are expected and should be preserved.
-- =============================================

SELECT 'Customers - Email' AS Column_Name,
       COUNT(*) AS Null_Count
FROM Customers WHERE Email IS NULL

UNION ALL
SELECT 'Subscriptions - End Date', COUNT(*)
FROM Subscriptions WHERE Subscription_End_Date IS NULL

UNION ALL
SELECT 'Subscriptions - Cancellation Date', COUNT(*)
FROM Subscriptions WHERE Cancellation_Request_Date IS NULL

UNION ALL
SELECT 'Support Tickets - Resolution Date', COUNT(*)
FROM Support_Tickets WHERE Resolution_Date IS NULL

UNION ALL
SELECT 'Support Tickets - Resolution Time', COUNT(*)
FROM Support_Tickets WHERE Resolution_Time_Hours IS NULL

UNION ALL
SELECT 'Campaign Interactions - Opened Date', COUNT(*)
FROM Campaign_Interactions WHERE Opened_Date IS NULL

UNION ALL
SELECT 'Campaign Interactions - Clicked Date', COUNT(*)
FROM Campaign_Interactions WHERE Clicked_Date IS NULL

UNION ALL
SELECT 'Campaign Interactions - Conversion Date', COUNT(*)
FROM Campaign_Interactions WHERE Conversion_Date IS NULL

UNION ALL
SELECT 'Product Usage - Last Login Date', COUNT(*)
FROM Product_Usage WHERE Last_Login_Date IS NULL;
GO


-- =============================================
-- 4. SUBSCRIPTION DATE VALIDATION
-- Checks invalid subscription date sequences.
-- =============================================

SELECT *
FROM Subscriptions
WHERE Subscription_End_Date < Subscription_Start_Date
   OR Cancellation_Request_Date < Subscription_Start_Date;


-- =============================================
-- 5. SUPPORT TICKET DATE VALIDATION
-- Checks whether resolution dates precede ticket dates.
-- =============================================

SELECT *
FROM Support_Tickets
WHERE Resolution_Date < Ticket_Date;


-- =============================================
-- 6. CAMPAIGN INTERACTION DATE VALIDATION
-- Expected sequence: Sent -> Opened -> Clicked -> Converted.
-- =============================================

SELECT
    SUM(CASE WHEN Opened_Date < Sent_Date
             THEN 1 ELSE 0 END) AS Opened_Before_Sent,

    SUM(CASE WHEN Clicked_Date < Opened_Date
             THEN 1 ELSE 0 END) AS Clicked_Before_Opened,

    SUM(CASE WHEN Conversion_Date < Clicked_Date
             THEN 1 ELSE 0 END) AS Conversion_Before_Clicked
FROM Campaign_Interactions;


-- =============================================
-- 7. MARKETING CAMPAIGN DATE VALIDATION
-- Checks whether campaign end dates precede start dates.
-- =============================================

SELECT *
FROM Marketing_Campaigns
WHERE Campaign_End_Date < Campaign_Start_Date;


-- =============================================
-- 8. PRODUCT USAGE DATE VALIDATION
-- Checks reporting periods and last login dates.
-- =============================================

SELECT *
FROM Product_Usage
WHERE Activity_Date < Reporting_Period_Start
   OR Activity_Date > Reporting_Period_End
   OR Last_Login_Date > Reporting_Period_End
   OR Days_Since_Last_Login < 0;


-- =============================================
-- 9. SUBSCRIPTION EVENT DATE VALIDATION
-- Checks events before subscription start dates.
-- =============================================

SELECT
    e.Event_ID,
    e.Subscription_ID,
    e.Event_Date,
    s.Subscription_Start_Date
FROM Subscription_Events e
JOIN Subscriptions s
    ON e.Subscription_ID = s.Subscription_ID
WHERE e.Event_Date < s.Subscription_Start_Date;


-- =============================================
-- 10. PAYMENT VALIDATION
-- Checks negative amounts and excessive refunds.
-- =============================================

SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN Payment_Amount < 0
             THEN 1 ELSE 0 END) AS Negative_Payments,

    SUM(CASE WHEN Refund_Amount < 0
             THEN 1 ELSE 0 END) AS Negative_Refunds,

    SUM(CASE WHEN Discount_Amount < 0
             THEN 1 ELSE 0 END) AS Negative_Discounts,

    SUM(CASE WHEN Tax_Amount < 0
             THEN 1 ELSE 0 END) AS Negative_Tax,

    SUM(CASE WHEN Refund_Amount > Payment_Amount
             THEN 1 ELSE 0 END) AS Excess_Refunds

FROM Payments;


-- =============================================
-- 11. SUPPORT TICKET VALIDATION
-- Checks resolution status, time and satisfaction scores.
-- =============================================

SELECT
    COUNT(*) AS Total_Tickets,

    SUM(CASE
        WHEN Ticket_Status = 'Resolved'
             AND Resolution_Date IS NULL
        THEN 1 ELSE 0 END) AS Resolved_Without_Date,

    SUM(CASE
        WHEN Ticket_Status IN ('Open', 'In Progress')
             AND Resolution_Date IS NOT NULL
        THEN 1 ELSE 0 END) AS Unresolved_With_Date,

    SUM(CASE
        WHEN Resolution_Time_Hours < 0
        THEN 1 ELSE 0 END) AS Negative_Resolution_Time,

    SUM(CASE
        WHEN Customer_Satisfaction_Score NOT BETWEEN 1 AND 5
        THEN 1 ELSE 0 END) AS Invalid_Satisfaction_Scores

FROM Support_Tickets;


-- =============================================
-- 12. CAMPAIGN CONVERSION VALIDATION
-- Checks conversion status against conversion dates.
-- =============================================

SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Conversion_Status = 'Converted'
             AND Conversion_Date IS NULL
        THEN 1 ELSE 0 END) AS Converted_Without_Date,

    SUM(CASE
        WHEN Conversion_Status = 'Not Converted'
             AND Conversion_Date IS NOT NULL
        THEN 1 ELSE 0 END) AS Not_Converted_With_Date

FROM Campaign_Interactions;


-- =============================================
-- 13. PRODUCT USAGE METRIC VALIDATION
-- Checks for negative usage values.
-- =============================================

SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE WHEN Login_Count < 0 THEN 1 ELSE 0 END)
        AS Invalid_Logins,

    SUM(CASE WHEN Active_Minutes < 0 THEN 1 ELSE 0 END)
        AS Invalid_Minutes,

    SUM(CASE WHEN Projects_Created < 0 THEN 1 ELSE 0 END)
        AS Invalid_Projects,

    SUM(CASE WHEN Tasks_Completed < 0 THEN 1 ELSE 0 END)
        AS Invalid_Tasks,

    SUM(CASE WHEN Features_Used < 0 THEN 1 ELSE 0 END)
        AS Invalid_Features

FROM Product_Usage;


-- =============================================
-- END OF DATA VALIDATION
-- =============================================
