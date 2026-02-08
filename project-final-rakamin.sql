SELECT 
      Date AS order_date,
      CategoryName AS category_name,
      ProdName AS product_name,
      Price AS product_price,
      Quantity AS order_qty,
      ROUND((Price*Quantity),2) AS total_sales,
      CustomerEmail AS cust_email,
      CustomerCity AS cust_city
FROM `dataset_task5.Orders` Orders
INNER JOIN `dataset_task5.Customer` Customer ON Orders.CustomerID = Customer.CustomerID
INNER JOIN `dataset_task5.Products` Products ON Orders.ProdNumber = Products.ProdNumber
INNER JOIN `dataset_task5.ProductCategory` ProductCategory ON Products.Category = ProductCategory.CategoryID
ORDER BY Date;

SELECT *
FROM `dataset_task5.Orders`;

SELECT *
FROM `dataset_task5.Customer`;

SELECT *
FROM `dataset_task5.Products`;

SELECT *
FROM `dataset_task5.ProductCategory`;