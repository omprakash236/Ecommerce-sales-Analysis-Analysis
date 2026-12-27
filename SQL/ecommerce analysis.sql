--total orders
select count(*) as Total_Orders from orders;

-- total sales
select sum("Net_Amount") as Total_Sales from orders;
select * from orders;

-- top products
select "Product", sum("Net_Amount") as sales  from orders
group by "Product"
order by sales  desc limit 1;

-- top city
select "City", sum("Net_Amount") as sales from orders
group by "City"
order by sales desc limit 1;

-- monthly sales
select "Month", sum("Net_Amount") as sales from orders
group by "Month"
order by sales desc;

-- highest profit product
select "Product", sum("Profit") as profit from orders
group by "Product"
order by profit desc limit 2;

--Cancelled orders
select * from orders
where "Order_Status" = 'Cancelled';

-- catgory wise total sales
select "Category", sum("Net_Amount") as total_sales from orders
group by "Category"
order by total_sales desc;
 select * from orders;

--payment mode analysis
SELECT "Payment_Mode",COUNT(*) AS total_orders,
SUM("Net_Amount") AS total_sales FROM orders
GROUP BY "Payment_Mode"
ORDER BY total_sales DESC;



