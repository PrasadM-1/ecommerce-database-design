--Question 1: List all products with their respective category names, ordered alphabetically by category and then by highest price.

SELECT P.name AS Product_name,
       C.category_name AS Category,
       P.price AS Price, 
       P.stock_quantity AS Quantity
FROM Products P
INNER JOIN Categories C
ON C.category_id = P.category_id
ORDER BY C.category_name ASC, P.price DESC;


--Question 2: Find the total number of orders and the total amount spent by each customer. Include only orders with a 'Success' payment status, and order the results from highest to lowest spender.

SELECT C.first_name, C.last_name,
       COUNT(O.order_id) AS 'Total Orders',
       SUM(P.amount) AS 'Total Payment'
FROM Customers C
INNER JOIN Orders O
ON C.customer_id = O.customer_id
INNER JOIN Payments P
ON O.order_id = P.order_id
WHERE P.payment_status = 'Success'
GROUP BY C.customer_id, C.first_name, C.last_name
ORDER BY `Total Payment` DESC;


-- Question 3: Write a query to retrieve the names and prices of all products in the inventory that have never been purchased by any customer.

SELECT name As Product_name, price
FROM Products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id
    FROM Order_items
);


-- Question 4: Create a virtual View named 'Pending_Orders_Dashboard' that displays the order ID, the customer's full name, the order date, and the total amount for all orders that currently have a 'Pending' status.

CREATE VIEW Pending_Orders_Dashboard As
SELECT O.order_id As Order_ID,
       CONCAT(C.first_name, ' ',C.last_name) AS Customer_Name,
       O.order_date AS Order_Date,
       O.total_amount AS Amount
FROM Customers C
INNER JOIN Orders O
ON C.customer_id = O.customer_id
WHERE O.status = 'Pending';

-- View :
SELECT * FROM Pending_Orders_Dashboard;


-- Question 5: Create a trigger that automatically reduces the stock_quantity of a product whenever a new item is added to an order.

DELIMITER //

CREATE TRIGGER After_Order_Insert
AFTER INSERT ON Order_Items
FOR EACH ROW
BEGIN 
      UPDATE Products
      SET stock_quantity = stock_quantity - NEW.quantity
      WHERE product_id = NEW.product_id;
END // 

DELIMITER ;