 create database retail_store_sales;
 use retail_store_sales;
select * from retail_store_sales_cleaned;

SELECT
    `Transaction ID`,
    `Total Spent`,
    CASE
        WHEN `Total Spent` < 100 THEN 'Small'
        WHEN `Total Spent` BETWEEN 100 AND 500 THEN 'Medium'
        ELSE 'Large'
    END AS order_size
FROM retail_store_sales_cleaned;

SELECT
    SUM(`Total Spent`) AS total_sales,
    SUM(`Quantity`) AS total_quantity,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned;

SELECT
    Category,
    Item,
    SUM(`Total Spent`) AS total_sales,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned
GROUP BY Category, Item;

SELECT
    Item,
    SUM(`Total Spent`) AS total_sales
FROM retail_store_sales_cleaned
GROUP BY Item
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    `Customer ID`,
    COUNT(DISTINCT `Transaction ID`) AS order_count,
    SUM(`Total Spent`) AS total_spent
FROM retail_store_sales_cleaned
GROUP BY `Customer ID`
HAVING order_count > 1;

SELECT
    DATE_FORMAT(`Transaction Date`, '%Y-%m') AS month,
    SUM(`Total Spent`) AS total_sales,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned
GROUP BY month
ORDER BY month;

SELECT
    `Discount Applied`,
    SUM(`Total Spent`) AS total_sales,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned
GROUP BY `Discount Applied`;

SELECT
    `Transaction ID`,
    `Customer ID`,
    Category,
    Item,
    `Total Spent`,
    (`Total Spent` - (`Price Per Unit` * `Quantity`)) AS profit,
    `Discount Applied`
FROM retail_store_sales_cleaned
WHERE (`Total Spent` - (`Price Per Unit` * `Quantity`)) < 0;

SELECT
    Location,
    SUM(`Total Spent`) AS total_sales,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned
GROUP BY Location;

SELECT
    `Customer ID`,
    COUNT(DISTINCT `Transaction ID`) AS total_orders,
    SUM(`Total Spent`) AS total_sales,
    SUM(`Total Spent` - (`Price Per Unit` * `Quantity`)) AS total_profit
FROM retail_store_sales_cleaned
GROUP BY `Customer ID`;


