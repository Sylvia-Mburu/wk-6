--question one: INNER JOIN- returns employees with a matching office--

SELECT e.firstName, e.lastName, e.email, o.officeCode
FROM employees e
INNER JOIN offices o
  ON e.officeCode = o.officeCode;


--question 2: LEFT JOIN--

SELECT p.productName, p.productVendor, pl.productLine
FROM products p
LEFT JOIN productlines pl
  ON p.productLine = pl.productLine;


--QUESTION 3 RIGHT JOIN-ensures all orders appear, even if an order somehow doesn’t have a matching customer WITH A LIMIT OF THE FIRST 10--

SELECT o.orderDate, o.shippedDate, o.status, o.customerNumber
FROM customers c
RIGHT JOIN orders o
  ON c.customerNumber = o.customerNumber
LIMIT 10;
