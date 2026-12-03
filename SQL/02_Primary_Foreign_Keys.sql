USE CloudFlow;
GO

-- Check whether subscriptions contains invalid Customer_IDs

SELECT 
	s.Customer_ID,
	COUNT(*) AS Invalid_Rows
FROM subscriptions s 
LEFT JOIN Customers c 
	ON s.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL
GROUP BY s.Customer_ID;

-- Check invalid Subscription IDs in Payments

SELECT 
	p.Subscription_ID,
	COUNT(*) AS Invalid_Records
FROM payments p 
LEFT JOIN subscriptions s 
	ON p.Subscription_ID = s.Subscription_ID
WHERE s.Subscription_ID IS NULL
GROUP BY p.Subscription_ID;

-- Check invalid Customer ID in payments 

SELECT 
	p.Customer_ID,
	COUNT(*) AS Invalid_Records 
FROM payments p
LEFT JOIN subscriptions s
	ON p.Customer_ID = s.Customer_ID
WHERE s.Customer_ID IS NULL 
GROUP BY p.Customer_ID 

-- Check invalid Customer IDs in support tickets

SELECT 
	st.Customer_ID,
	COUNT(*) AS Invalid_Records 
FROM support_tickets st
LEFT JOIN customers c
	ON st.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL 
GROUP BY st.Customer_ID;

-- Check invalid subscriptions in support tickets 
SELECT 
	st.Subscription_ID,
	COUNT(*) AS Invalid_Records 
FROM support_tickets st
LEFT JOIN subscriptions s
	ON st.Subscription_ID = s.Subscription_ID
WHERE s.Subscription_ID IS NULL AND s.Subscription_ID IS NOT NULL
GROUP BY st.Subscription_ID;

-- Invalid Subscription IDs in subscription_events 

SELECT 
	se.Subscription_ID,
	COUNT(*) AS Invalid_record
FROM subscription_events se 
LEFT JOIN subscriptions s 
	ON se.Subscription_ID = s.Subscription_ID
WHERE s.Subscription_ID IS NULL
GROUP BY se.Subscription_ID;

-- Check invalid Customer IDs in subscription_events 

SELECT 
	se.Customer_ID,
	COUNT(*) AS Invalid_Records 
FROM subscription_events se
LEFT JOIN customers c
	ON se.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL 
GROUP BY se.Customer_ID;

-- Check invalid Campaign ID in campaign interactions

SELECT 
	ci.Campaign_ID, 
	COUNT(*) AS Invalid_Records
FROM campaign_interactions ci
LEFT JOIN marketing_campaigns mc
	ON ci.Campaign_ID = mc.Campaign_ID
WHERE mc.Campaign_ID IS NULL 
GROUP BY ci.Campaign_ID;

-- Check invalid Customer IDs in campaign interactions 

SELECT 
	ci.Customer_ID,
	COUNT(*) AS Invalid_Records 
FROM campaign_interactions ci
LEFT JOIN customers c
	ON ci.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL 
GROUP BY ci.Customer_ID;

-- Invalid Subscription IDs in campaign interactions

SELECT 
	ci.Subscription_ID,
	COUNT(*) AS Invalid_Records 
FROM campaign_interactions ci
LEFT JOIN subscriptions s
	ON ci.Subscription_ID = s.Subscription_ID
WHERE ci.Subscription_ID IS NOT NULL AND 
	  s.Subscription_ID IS NULL
GROUP BY ci.Subscription_ID;

-- Invalid Customer IDs in product usage

SELECT 
	pu.Customer_ID,
	COUNT(*) AS Invalid_Records 
FROM product_usage pu
LEFT JOIN customers c
	ON pu.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL 
GROUP BY pu.Customer_ID;

-- Invalid Subscription IDs in product usage

SELECT 
	pu.Subscription_ID,
	COUNT(*) AS Invalid_Records 
FROM product_usage pu
LEFT JOIN subscriptions s
	ON pu.Subscription_ID = s.Subscription_ID
WHERE s.Subscription_ID IS NULL AND 
	  pu.Subscription_ID IS NOT NULL
GROUP BY pu.Subscription_ID;

-- Checking existing Primary Keys
USE CloudFlow;
GO

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE CONSTRAINT_NAME IN (
    SELECT CONSTRAINT_NAME
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_TYPE = 'PRIMARY KEY'
)
ORDER BY TABLE_NAME;

-- Create Foreign Key Constraints

-- 1. Customers --> Subscriptions
ALTER TABLE subscriptions 
ADD CONSTRAINT FK_Subscriptions_Customers
FOREIGN KEY (Customer_ID)
REFERENCES customers(Customer_ID);
GO 

-- 2. Subscriptions --> Payments
ALTER TABLE payments 
ADD CONSTRAINT FK_Payments_Subscriptions
FOREIGN KEY (Subscription_ID)
REFERENCES subscriptions (Subscription_ID);
GO

-- 3.Customers --> Payments
ALTER TABLE payments 
ADD CONSTRAINT FK_Payments_Customers 
FOREIGN KEY (Customer_ID)
REFERENCES customers (Customer_ID);
GO

-- 4. Marketing Campaigns --> Campaign Interactions 
ALTER TABLE campaign_interactions
ADD CONSTRAINT FK_Interactions_Campaigns
FOREIGN KEY (Campaign_ID)
REFERENCES marketing_campaigns (Campaign_ID);
GO

--5. Customers --> Campaign Interactions 
ALTER TABLE campaign_interactions
ADD CONSTRAINT FK_Campaign_Interactions_Customers 
FOREIGN KEY (Customer_ID)
REFERENCES customers (Customer_ID);
Go

-- 6. Subscriptions --> Campaign Interactions
ALTER TABLE campaign_interactions
ADD CONSTRAINT FK_Campaign_Interactions_Subscriptions
FOREIGN KEY (Subscription_ID)
REFERENCES subscriptions (Subscription_ID);
GO

-- 7. Subscriptions --> Product Usage
ALTER TABLE product_usage
ADD CONSTRAINT FK_Product_Usage_Subscriptions
FOREIGN KEY (Subscription_ID)
REFERENCES subscriptions(Subscription_ID);
GO

-- 8. Customers --> Product Usage
ALTER TABLE product_usage
ADD CONSTRAINT FK_Product_Usage_Customers
FOREIGN KEY (Customer_ID)
REFERENCES customers (Customer_ID);
GO

-- 9. Customers --> Subscription Events
ALTER TABLE subscription_events
ADD CONSTRAINT FK_Subscription_Events_Customers
FOREIGN KEY (Customer_ID)
REFERENCES customers (Customer_ID);
GO

-- 10 Subscriptions --> Subcription Events
ALTER TABLE subscription_events 
ADD CONSTRAINT FK_Subscription_Events_Subscriptions
FOREIGN KEY (Subscription_ID) 
REFERENCES subscriptions (Subscription_ID);
GO

-- 11. Subscriptions --> Support tickets
ALTER TABLE support_tickets 
ADD CONSTRAINT FK_Support_Tickets_Subscriptions 
FOREIGN KEY (Subscription_ID)
REFERENCES subscriptions (Subscription_ID);
GO

-- 12. Customers --> Support Tickets
ALTER TABLE support_tickets
ADD CONSTRAINT FK_Support_Tickets_Customers 
FOREIGN KEY (Customer_ID)
REFERENCES customers (Customer_ID);
GO


SELECT
    name AS Foreign_Key_Name,
    OBJECT_NAME(parent_object_id) AS Child_Table,
    OBJECT_NAME(referenced_object_id) AS Parent_Table
FROM sys.foreign_keys
ORDER BY Child_Table, Foreign_Key_Name;