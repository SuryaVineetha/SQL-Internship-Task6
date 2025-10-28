-- 1. Scalar Subquery (SELECT clause)
-- Show each product with its average order quantity
SELECT 
    Product_ID,
    Name,
    (SELECT AVG(Quantity) 
     FROM Order_Item 
     WHERE Order_Item.Product_ID = Product.Product_ID) AS Avg_Quantity
FROM Product;

-- 2. Subquery in WHERE (IN)
-- Show customers who have placed an order
SELECT Name, Email
FROM Customer
WHERE Customer_ID IN (SELECT Customer_ID FROM Orders);

-- 3. Subquery using EXISTS
-- Show customers who made at least one payment (uses Orders -> Payment link)
SELECT c.Name, c.Email
FROM Customer c
WHERE EXISTS (
    SELECT 1
    FROM Orders o
    JOIN Payment p ON p.Order_ID = o.Order_ID
    WHERE o.Customer_ID = c.Customer_ID
);


-- 4. Correlated Subquery
-- Show orders whose total amount is greater than the average order amount
SELECT Order_ID, Total_Amount
FROM Orders o
WHERE Total_Amount > (
    SELECT AVG(Total_Amount) 
    FROM Orders 
    WHERE Customer_ID = o.Customer_ID
);

-- 5. Subquery in FROM (Derived Table)
-- Find customers with total order amount greater than 5000
SELECT Customer_ID, SUM(Total_Amount) AS TotalSpent
FROM Orders
GROUP BY Customer_ID
HAVING SUM(Total_Amount) > 5000;

