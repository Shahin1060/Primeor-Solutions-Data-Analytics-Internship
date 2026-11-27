USE internship;


-- Top 10 Profitable Products

SELECT product_name, round(sum(profit), 3)AS total_profit
FROM dataset
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;


-- Top 10 customers by sales

SELECT Customer_Name, round(sum(sales), 3)AS total_sales
FROM dataset
GROUP BY Customer_Name
ORDER BY total_sales DESC
LIMIT 10;


-- Region-wise total sales

SELECT Region, round(SUM(Sales),3) AS total_sales
FROM dataset
GROUP BY Region;


--  Category-wise average profit 

SELECT Category, round(avg(Profit),3) AS Avg_profit
FROM dataset
GROUP BY Category 
order by Avg_profit;


-- Highest discount category 

-- The question was not clearly specified, so I tried three different methods to identify the category with the highest discount: maximum discount, average discount, and total discount amount.


select Category, round(max(Discount),3) as highest_discount
from dataset
group by Category
order by highest_discount DESC
limit 1;


select Category, round(sum(Discount),3) as total_discount
from dataset
group by Category
order by total_discount DESC
limit 1;



select Category, round(sum(sales*Discount),3) as total_discount_amount
from dataset
group by Category
order by total_discount_amount DESC
limit 1;



-- • Orders with negative profit 

select Order_id, Product_name,Profit
from dataset
where Profit <0;


-- • Monthly sales trend 


SELECT YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM dataset
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY year, month;


--  Market-wise revenue analysis

SELECT market,ROUND(SUM(sales), 3) AS total_revenue
FROM dataset
GROUP BY market
ORDER BY total_revenue DESC;



-- Top-performing sub-categories


SELECT Sub_Category,ROUND(SUM(sales), 3) AS total_sales
FROM dataset
GROUP BY Sub_Category
ORDER BY total_sales DESC
limit 10;


--  Ship mode usage analysis

SELECT ship_mode, COUNT(Order_id) AS total_orders
FROM dataset
GROUP BY ship_mode
ORDER BY total_orders DESC;



