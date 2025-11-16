
USE ecomm;
select * from customer_churn;

UPDATE CustomerData
SET 
    WarehouseToHome = COALESCE(WarehouseToHome, ROUND((SELECT AVG(WarehouseToHome) FROM CustomerData))),
    HourSpendOnApp = COALESCE(HourSpendOnApp, ROUND((SELECT AVG(HourSpendOnApp) FROM CustomerData))),
    OrderAmountHikeFromLastYear = COALESCE(OrderAmountHikeFromLastYear, ROUND((SELECT AVG(OrderAmountHikeFromLastYear) FROM CustomerData))),
    DaySinceLastOrder = COALESCE(DaySinceLastOrder, ROUND((SELECT AVG(DaySinceLastOrder) FROM CustomerData)));
    
SELECT TOP  Tenure 
FROM CustomerData 
GROUP BY Tenure 
ORDER BY COUNT(*) DESC


DELETE FROM your_table_name
WHERE WarehouseToHome > 100;






UPDATE your_table_name
SET PreferredLoginDevice = REPLACE(PreferredLoginDevice, 'Phone', 'Mobile Phone');
UPDATE your_table_name
SET PreferedOrderCat = REPLACE(PreferedOrderCat, 'Mobile', 'Mobile Phone');



UPDATE your_table_name
SET PreferredPaymentMode = CASE
    WHEN PreferredPaymentMode = 'COD' THEN 'Cash on Delivery'
    WHEN PreferredPaymentMode = 'CC' THEN 'Credit Card'
    ELSE PreferredPaymentMode
END;



ALTER TABLE your_table_name
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;


ALTER TABLE your_table_name
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;



ALTER TABLE your_table_name
ADD COLUMN ComplaintReceived VARCHAR(3);

UPDATE your_table_name
SET ComplaintReceived = CASE
    WHEN Complain = 1 THEN 'Yes'
    ELSE 'No'
END;


ALTER TABLE your_table_name
ADD COLUMN ChurnStatus VARCHAR(10);

UPDATE your_table_name
SET ChurnStatus = CASE
    WHEN Churn = 1 THEN 'Churned'
    ELSE 'Active'
END;



ALTER TABLE your_table_name
DROP COLUMN Churn,
DROP COLUMN Complain;


SELECT ChurnStatus, COUNT(*) AS CustomerCount
FROM your_table_name
GROUP BY ChurnStatus;

SELECT
    AVG(tenure) AS Average_Tenure_of_Churned_Customers,
    SUM(cashback_amount) AS Total_Cashback_of_Churned_Customers
FROM
    Customers
WHERE
    Churn_Status = 'Yes';
    
    SELECT 
    CASE 
        WHEN COUNT(*) = 0 THEN 0
        ELSE 100.0 * SUM(CASE WHEN complained = 1 THEN 1 ELSE 0 END) / COUNT(*)
    END AS percent_churned_customers_complained
FROM customers
WHERE is_churned = 1;



SELECT city_tier, COUNT(*) AS churned_laptop_customers
FROM customers
WHERE is_churned = 1
AND preferred_order_category = 'Laptop & Accessory'
GROUP BY city_tier
ORDER BY churned_laptop_customers DESC
LIMIT 1;


SELECT payment_mode, COUNT(*) AS count
FROM customers
WHERE is_active = 1
GROUP BY payment_mode
ORDER BY count DESC
LIMIT 1;


SELECT 
    COALESCE(curr.order_year, last.order_year + 1) AS order_year,
    COALESCE(curr.total_order_amount, 0) - COALESCE(last.total_order_amount, 0) AS amount_hike
FROM
    (SELECT order_year, SUM(order_amount) AS total_order_amount
     FROM orders
     WHERE marital_status = 'Single'
       AND preferred_order_category = 'Mobile Phones'
     GROUP BY order_year) curr
LEFT JOIN
    (SELECT order_year, SUM(order_amount) AS total_order_amount
     FROM orders
     WHERE marital_status = 'Single'
       AND preferred_order_category = 'Mobile Phones'
     GROUP BY order_year) last
ON curr.order_year = last.order_year + 1;


SELECT AVG(devices_registered) AS avg_devices
FROM customers
WHERE preferred_payment_mode = 'UPI';


SELECT city_tier, COUNT(*) AS total_customers
FROM customers
GROUP BY city_tier
ORDER BY total_customers DESC
LIMIT 1;

SELECT gender, SUM(coupons_used) AS total_coupons
FROM customers
GROUP BY gender
ORDER BY total_coupons DESC
LIMIT 1;



SELECT 
    preferred_order_category, 
    COUNT(customer_id) AS customer_count,
    MAX(hours_spent_on_app) AS max_hours
FROM customers
GROUP BY preferred_order_category;

SELECT SUM(order_count) AS total_orders
FROM customers
WHERE preferred_payment_mode = 'Credit Card'
AND satisfaction_score = (
    SELECT MAX(satisfaction_score)
    FROM customers
    WHERE preferred_payment_mode = 'Credit Card'
);

SELECT AVG(satisfaction_score) AS avg_satisfaction_complained
FROM customers
WHERE complained = 1;



SELECT preferred_order_category, COUNT(*) AS customer_count
FROM customers
WHERE coupons_used > 5
GROUP BY preferred_order_category;



SELECT preferred_order_category, AVG(cashback_amount) AS avg_cashback
FROM customers
GROUP BY preferred_order_category
ORDER BY avg_cashback DESC
LIMIT 3;


SELECT preferred_payment_mode
FROM customers
WHERE average_tenure = 10
AND order_count > 500;


SELECT 
    CASE
        WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
        WHEN WarehouseToHome <= 10 THEN 'Close Distance'
        WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
        ELSE 'Far Distance'
    END AS distance_category,
    churn_status,
    COUNT(*) AS customer_count
FROM customers
GROUP BY distance_category, churn_status
ORDER BY distance_category, churn_status;


SELECT *
FROM customers
WHERE marital_status = 'Married'
AND city_tier = 1
AND order_count > (
    SELECT AVG(order_count) FROM customers
);


CREATE TABLE ecomm.customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount DECIMAL(10, 2)
);


SELECT cr.ReturnID, cr.CustomerID, cr.ReturnDate, cr.RefundAmount,
       c.churned, c.complained, -- plus any other customer details needed
       c.customer_name, c.email -- example additional fields
FROM ecomm.customer_returns cr
INNER JOIN customers c ON cr.CustomerID = c.CustomerID
WHERE c.churned = 1
  AND c.complained = 1;









