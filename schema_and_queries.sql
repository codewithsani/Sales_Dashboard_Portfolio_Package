DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
  order_id VARCHAR(20) PRIMARY KEY,
  order_date DATE NOT NULL,
  year INTEGER NOT NULL,
  month VARCHAR(7) NOT NULL,
  region VARCHAR(20) NOT NULL,
  sales_channel VARCHAR(20) NOT NULL,
  customer_segment VARCHAR(20) NOT NULL,
  product_id VARCHAR(10) NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  quantity INTEGER NOT NULL,
  unit_price DECIMAL(12,2) NOT NULL,
  discount DECIMAL(5,4) NOT NULL,
  revenue DECIMAL(14,2) NOT NULL,
  unit_cost DECIMAL(12,2) NOT NULL,
  total_cost DECIMAL(14,2) NOT NULL,
  profit DECIMAL(14,2) NOT NULL,
  profit_margin DECIMAL(8,4) NOT NULL
);

-- Executive KPIs
SELECT ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(SUM(profit) / NULLIF(SUM(revenue), 0), 4) AS profit_margin,
       COUNT(DISTINCT order_id) AS total_orders
FROM sales;

-- Monthly performance
SELECT month, ROUND(SUM(revenue), 2) AS revenue, ROUND(SUM(profit), 2) AS profit
FROM sales GROUP BY month ORDER BY month;

-- Top 10 products
SELECT product_name, ROUND(SUM(revenue), 2) AS revenue, ROUND(SUM(profit), 2) AS profit
FROM sales GROUP BY product_name ORDER BY revenue DESC LIMIT 10;

-- Regional performance
SELECT region, ROUND(SUM(revenue), 2) AS revenue, ROUND(SUM(profit), 2) AS profit,
       ROUND(SUM(profit) / NULLIF(SUM(revenue), 0), 4) AS margin
FROM sales GROUP BY region ORDER BY revenue DESC;

-- Discount impact
SELECT discount, COUNT(*) AS orders, ROUND(AVG(profit_margin), 4) AS avg_margin
FROM sales GROUP BY discount ORDER BY discount;
