SELECT s.name AS name
FROM SalesPerson AS s
WHERE s.sales_id NOT IN (
    SELECT o.sales_id
    FROM Orders AS o
    JOIN Company AS c
    ON o.com_id=c.com_id
    WHERE c.name='RED'
);
