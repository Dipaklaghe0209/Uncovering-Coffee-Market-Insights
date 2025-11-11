select * from city;
select * from customers;
select * from products;
select * from sales;


-- Q.1 Coffee Consumers Count
-- How many people in each city are estimated to consume coffee, given that 25% of the population does?
select city_name ,
round((
population *0.25)/1000000,2) as coffee_consumers_in_millions ,
city_rank 
from city
order by 2 desc;


-- -- Q.2
-- Total Revenue from Coffee Sales
-- What is the total revenue generated from coffee sales across all cities in the last quarter of 2023?

-- Total revenue in last quarter of 2023
SELECT 
    SUM(total) AS total_revenue
FROM sales
WHERE 
    YEAR(sale_date) = 2023
    AND QUARTER(sale_date) = 4;

-- Total revenue per city in last quarter of 2023
SELECT 
    ci.city_name,
    SUM(s.total) AS total_revenue
FROM sales AS s
JOIN customers AS c
    ON s.customer_id = c.customer_id
JOIN city AS ci
    ON ci.city_id = c.city_id
WHERE 
    YEAR(s.sale_date) = 2023
    AND QUARTER(s.sale_date) = 4
GROUP BY 
    ci.city_name
ORDER BY 
    total_revenue DESC;

-- Q.3
-- Sales Count for Each Product
-- How many units of each coffee product have been sold?

SELECT 
    p.product_name,
    COUNT(s.sale_id) AS total_orders
FROM products AS p
LEFT JOIN sales AS s
    ON s.product_id = p.product_id
GROUP BY 
    p.product_name
ORDER BY 
    total_orders DESC;

-- Q.4
-- Average Sales Amount per City
-- What is the average sales amount per customer in each city?

SELECT 
    ci.city_name,
    SUM(s.total) AS total_revenue,
    COUNT(DISTINCT s.customer_id) AS total_customers,
    ROUND(
        SUM(s.total) / COUNT(DISTINCT s.customer_id),
        2
    ) AS avg_sale_per_customer
FROM sales AS s
JOIN customers AS c
    ON s.customer_id = c.customer_id
JOIN city AS ci
    ON ci.city_id = c.city_id
GROUP BY 
    ci.city_name
ORDER BY 
    total_revenue DESC;



-- Q5: City Population and Coffee Consumers (25%)

WITH city_table AS (
    SELECT 
        city_name,
        ROUND((population * 0.25) / 1000000, 2) AS coffee_consumers
    FROM city
),
customers_table AS (
    SELECT 
        ci.city_name,
        COUNT(DISTINCT c.customer_id) AS unique_customers
    FROM sales AS s
    JOIN customers AS c ON c.customer_id = s.customer_id
    JOIN city AS ci ON ci.city_id = c.city_id
    GROUP BY ci.city_name
)
SELECT 
    ct.city_name,
    ct.coffee_consumers AS coffee_consumer_in_millions,
    cu.unique_customers
FROM city_table AS ct
JOIN customers_table AS cu 
    ON ct.city_name = cu.city_name;

-- Q6: Top 3 Selling Products by City

SELECT * 
FROM (
    SELECT 
        ci.city_name,
        p.product_name,
        COUNT(s.sale_id) AS total_orders,
        DENSE_RANK() OVER (PARTITION BY ci.city_name ORDER BY COUNT(s.sale_id) DESC) AS rnk
    FROM sales AS s
    JOIN products AS p ON s.product_id = p.product_id
    JOIN customers AS c ON c.customer_id = s.customer_id
    JOIN city AS ci ON ci.city_id = c.city_id
    GROUP BY ci.city_name, p.product_name
) AS ranked
WHERE rnk <= 3
ORDER BY city_name, total_orders DESC;


-- Q7: Customer Segmentation by City (Coffee Buyers)

SELECT 
    ci.city_name,
    COUNT(DISTINCT c.customer_id) AS unique_customers
FROM city AS ci
JOIN customers AS c ON c.city_id = ci.city_id
JOIN sales AS s ON s.customer_id = c.customer_id
JOIN products AS p ON p.product_id = s.product_id
WHERE p.product_name LIKE '%Coffee%'
GROUP BY ci.city_name
ORDER BY unique_customers DESC;

-- Q8: Average Sale vs Rent 
-- Find each city and their average sale per customer and avg rent per customer


WITH city_table AS (
    SELECT 
        ci.city_name,
        SUM(s.total) AS total_revenue,
        COUNT(DISTINCT s.customer_id) AS total_customers,
        ROUND(SUM(s.total) / COUNT(DISTINCT s.customer_id), 2) AS avg_sale_per_customer
    FROM sales AS s
    JOIN customers AS c ON s.customer_id = c.customer_id
    JOIN city AS ci ON ci.city_id = c.city_id
    GROUP BY ci.city_name
),
city_rent AS (
    SELECT 
        city_name,
        estimated_rent
    FROM city
)
SELECT 
    cr.city_name,
    cr.estimated_rent,
    ct.total_customers,
    ct.avg_sale_per_customer,
    ROUND(cr.estimated_rent / ct.total_customers, 2) AS avg_rent_per_customer
FROM city_rent AS cr
JOIN city_table AS ct ON cr.city_name = ct.city_name
ORDER BY ct.avg_sale_per_customer DESC;


-- Q9: Monthly Sales Growth by City

WITH monthly_sales AS (
    SELECT 
        ci.city_name,
        MONTH(s.sale_date) AS month,
        YEAR(s.sale_date) AS year,
        SUM(s.total) AS total_sales
    FROM sales AS s
    JOIN customers AS c ON c.customer_id = s.customer_id
    JOIN city AS ci ON ci.city_id = c.city_id
    GROUP BY ci.city_name, MONTH(s.sale_date), YEAR(s.sale_date)
),
growth_ratio AS (
    SELECT
        city_name,
        month,
        year,
        total_sales AS current_month_sales,
        LAG(total_sales, 1) OVER (PARTITION BY city_name ORDER BY year, month) AS last_month_sales
    FROM monthly_sales
)
SELECT
    city_name,
    month,
    year,
    current_month_sales,
    last_month_sales,
    ROUND(((current_month_sales - last_month_sales) / last_month_sales) * 100, 2) AS growth_percentage
FROM growth_ratio
WHERE last_month_sales IS NOT NULL
ORDER BY city_name, year, month;

-- Q10: Market Potential Analysis
-- Identify top 3 city based on highest sales, return city name, total sale, total rent, total customers, estimated coffee consumer


WITH city_table AS (
    SELECT 
        ci.city_name,
        SUM(s.total) AS total_revenue,
        COUNT(DISTINCT s.customer_id) AS total_customers,
        ROUND(SUM(s.total) / COUNT(DISTINCT s.customer_id), 2) AS avg_sale_per_customer
    FROM sales AS s
    JOIN customers AS c ON s.customer_id = c.customer_id
    JOIN city AS ci ON ci.city_id = c.city_id
    GROUP BY ci.city_name
),
city_rent AS (
    SELECT 
        city_name,
        estimated_rent,
        ROUND((population * 0.25) / 1000000, 3) AS estimated_coffee_consumers_million
    FROM city
)
SELECT 
    cr.city_name,
    ct.total_revenue,
    cr.estimated_rent AS total_rent,
    ct.total_customers,
    cr.estimated_coffee_consumers_million,
    ct.avg_sale_per_customer,
    ROUND(cr.estimated_rent / ct.total_customers, 2) AS avg_rent_per_customer
FROM city_rent AS cr
JOIN city_table AS ct ON cr.city_name = ct.city_name
ORDER BY ct.total_revenue DESC
LIMIT 3;


