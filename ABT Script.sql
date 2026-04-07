WITH base AS (
    SELECT
        strftime('%Y-%m', order_date) AS month,
        region,
        product_category,
        customer_segment,
        order_id,
        profit,
        sales_amount,
        COGS,
        quantity,
        discount_rate,
        ship_mode
    FROM orders
    WHERE order_id IS NOT NULL
)
SELECT
    month,
    CASE
        WHEN substr(month,6,2) IN ('01','02','03') THEN 'Q1'
        WHEN substr(month,6,2) IN ('04','05','06') THEN 'Q2'
        WHEN substr(month,6,2) IN ('07','08','09') THEN 'Q3'
        WHEN substr(month,6,2) IN ('10','11','12') THEN 'Q4'
    END AS quarter,
    region,
    product_category,
    customer_segment,
    SUM(discount_rate) AS total_discount,
    AVG(discount_rate) AS average_discount,
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales_amount) AS total_sales,
    SUM(COGS) AS total_cogs,
    SUM(profit) AS total_profit,
    SUM(quantity) AS units_sold
FROM base
GROUP BY
    month,
    region,
    quarter,
    product_category,
    customer_segment,
    ship_mode
ORDER BY
    month,
    quarter DESC;