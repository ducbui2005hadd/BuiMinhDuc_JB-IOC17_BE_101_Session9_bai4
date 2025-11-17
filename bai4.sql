CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount NUMERIC(10, 2)
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount) VALUES
(1, 101, '2025-01-01', 500),  
(2, 102, '2025-01-02', 1200), 
(1, 103, '2025-01-03', 800), 
(3, 101, '2025-01-04', 300), 
(2, 104, '2025-01-05', 400); 

CREATE VIEW CustomerSales AS
SELECT 
    customer_id,
    SUM(amount) AS total_amount
FROM 
    Sales
GROUP BY 
    customer_id;

	SELECT * FROM CustomerSales 
WHERE total_amount > 1000;

UPDATE CustomerSales 
SET total_amount = 5000 
WHERE customer_id = 1;

--ERROR