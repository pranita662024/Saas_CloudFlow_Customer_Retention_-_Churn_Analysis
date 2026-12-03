
-- =============================================
-- PROJECT: CloudFlow SaaS Churn Analysis
-- FILE: 04_Data_Cleaning.sql
-- PURPOSE: Data Quality Checks and Cleaning Views
-- =============================================


-- =============================================
-- 1. CAMPAIGN INTERACTION CLEANING VIEW
-- Identifies incorrect campaign interaction timelines.
-- =============================================

CREATE OR ALTER VIEW vw_Clean_Campaign_Interactions
AS
SELECT
    *,
    CASE
        WHEN Clicked_Date < Opened_Date
            THEN 'Invalid Click Timeline'
        WHEN Conversion_Date < Clicked_Date
            THEN 'Invalid Conversion Timeline'
        ELSE 'Valid'
    END AS Data_Quality_Status
FROM Campaign_Interactions;
GO


-- Check campaign interaction quality

SELECT
    Data_Quality_Status,
    COUNT(*) AS Total_Records
FROM vw_Clean_Campaign_Interactions
GROUP BY Data_Quality_Status;
GO


-- =============================================
-- 2. SUBSCRIPTION EVENT CLEANING VIEW
-- Identifies date, amount and plan inconsistencies.
-- =============================================

CREATE OR ALTER VIEW vw_Clean_Subscription_Events
AS
SELECT
    se.*,
    s.Subscription_Status,
    s.Subscription_End_Date,
    s.Cancellation_Request_Date,

    -- Check event dates
    CASE
        WHEN se.Event_Date > s.Subscription_End_Date
            THEN 'Event After Subscription End'
        WHEN se.Event_Date > s.Cancellation_Request_Date
            THEN 'Event After Cancellation Request'
        ELSE 'Valid'
    END AS Event_Date_Status,

    -- Check unchanged amounts
    CASE
        WHEN se.Event_Type IN ('Upgrade', 'Downgrade')
             AND se.Previous_Amount = se.New_Amount
            THEN 'Unchanged Amount'
        ELSE 'Valid'
    END AS Amount_Status,

    -- Check unchanged plans
    CASE
        WHEN se.Event_Type IN ('Upgrade', 'Downgrade')
             AND se.Previous_Plan = se.New_Plan
            THEN 'Unchanged Plan'
        ELSE 'Valid'
    END AS Plan_Status,

    -- Check upgrade/downgrade direction
    CASE
        WHEN se.Event_Type IN ('Upgrade', 'Downgrade')
             AND se.Previous_Plan = se.New_Plan
            THEN 'Unchanged Plan'

        WHEN se.Event_Type = 'Upgrade'
             AND (
                 (se.Previous_Plan = 'Basic'
                  AND se.New_Plan IN ('Professional', 'Enterprise'))
                 OR
                 (se.Previous_Plan = 'Professional'
                  AND se.New_Plan = 'Enterprise')
             )
            THEN 'Valid'

        WHEN se.Event_Type = 'Downgrade'
             AND (
                 (se.Previous_Plan = 'Enterprise'
                  AND se.New_Plan IN ('Professional', 'Basic'))
                 OR
                 (se.Previous_Plan = 'Professional'
                  AND se.New_Plan = 'Basic')
             )
            THEN 'Valid'

        WHEN se.Event_Type IN ('Upgrade', 'Downgrade')
             AND se.Previous_Plan IS NOT NULL
             AND se.New_Plan IS NOT NULL
            THEN 'Invalid Direction'

        ELSE 'Not Applicable'
    END AS Plan_Direction_Status

FROM Subscription_Events se
INNER JOIN Subscriptions s
    ON se.Subscription_ID = s.Subscription_ID;
GO


-- Check subscription event quality

SELECT
    Event_Date_Status,
    Amount_Status,
    Plan_Status,
    Plan_Direction_Status,
    COUNT(*) AS Total_Records
FROM vw_Clean_Subscription_Events
GROUP BY
    Event_Date_Status,
    Amount_Status,
    Plan_Status,
    Plan_Direction_Status
ORDER BY Total_Records DESC;
GO


-- =============================================
-- 3. SUBSCRIPTION VALIDATION
-- Checks pricing, discounts and subscription dates.
-- =============================================

-- Check pricing consistency by plan and billing cycle

SELECT
    Plan_Name,
    Billing_Cycle,
    MIN(Subscription_Amount) AS Minimum_Amount,
    MAX(Subscription_Amount) AS Maximum_Amount,
    COUNT(*) AS Total_Records
FROM Subscriptions
GROUP BY Plan_Name, Billing_Cycle
ORDER BY Plan_Name, Billing_Cycle;


-- Check invalid discounts

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Discount_Amount < 0 THEN 1 ELSE 0 END)
        AS Negative_Discounts,
    SUM(CASE WHEN Discount_Amount > Subscription_Amount THEN 1 ELSE 0 END)
        AS Excessive_Discounts
FROM Subscriptions;


-- Check subscription status against end dates

SELECT
    Subscription_Status,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Subscription_Status = 'Active'
             AND Subscription_End_Date IS NOT NULL
        THEN 1 ELSE 0
    END) AS Active_With_End_Date,
    SUM(CASE
        WHEN Subscription_Status = 'Cancelled'
             AND Subscription_End_Date IS NULL
        THEN 1 ELSE 0
    END) AS Cancelled_Without_End_Date
FROM Subscriptions
GROUP BY Subscription_Status;


-- =============================================
-- 4. PAYMENT VALIDATION
-- Checks payment amounts and refund consistency.
-- =============================================

SELECT
    Payment_Status,
    COUNT(*) AS Total_Records,
    SUM(CASE WHEN Payment_Amount < 0 THEN 1 ELSE 0 END)
        AS Negative_Payments,
    SUM(CASE WHEN Refund_Amount > Payment_Amount THEN 1 ELSE 0 END)
        AS Excess_Refunds
FROM Payments
GROUP BY Payment_Status;


-- =============================================
-- 5. SUPPORT TICKET VALIDATION
-- Checks resolution dates against ticket status.
-- =============================================

SELECT
    Ticket_Status,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Ticket_Status = 'Resolved'
             AND Resolution_Date IS NULL
        THEN 1 ELSE 0
    END) AS Resolved_Without_Date
FROM Support_Tickets
GROUP BY Ticket_Status;


-- =============================================
-- 6. CAMPAIGN CONVERSION VALIDATION
-- Checks conversion status and conversion dates.
-- =============================================

SELECT
    Conversion_Status,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Conversion_Status = 'Converted'
             AND Conversion_Date IS NULL
        THEN 1 ELSE 0
    END) AS Converted_Without_Date,
    SUM(CASE
        WHEN Conversion_Status = 'Not Converted'
             AND Conversion_Date IS NOT NULL
        THEN 1 ELSE 0
    END) AS Not_Converted_With_Date
FROM Campaign_Interactions
GROUP BY Conversion_Status;


-- =============================================
-- 7. PRODUCT USAGE VALIDATION
-- Checks for negative usage metrics.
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
-- END OF DATA CLEANING
-- Original data is preserved.
-- Anomalies are flagged rather than automatically
-- modified or deleted.
-- =============================================
