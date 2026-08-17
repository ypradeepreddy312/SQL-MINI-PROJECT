create database Sql_mini_project;
use Sql_mini_project;
drop database Sql_mini_project;
#------------------------------------TITLE OF THE PROJECT ==> E-Commerce Sales & Customer Analysis Using ----------------------------
show tables;

# ----------------------------------------------------------SQL ANALYSIS ----------------------------------------------------------

select *from customers;
select *from order_items;
select *from orders;
select *from products;

# ------Cheking null values--------
# customers table
select sum(customer_id is null) AS missing_id,
sum(customer_name is null) AS missing_name,
sum(email is null) AS missing_mail,
sum(gender is null) AS missing_gender,
sum(city is null) AS missing_city from  customers;
# no null values

# orders table
select *from orders;
select sum(order_id is null) AS missing_id,
sum(customer_id is null) AS missing_id,
sum(order_date is null) AS missing_date,
sum(order_status is null) AS missing_order_status
 from  orders;
 # no null values
  
# products table
select *from products;
# no null values

# order_items table
select *from order_items;
# no null values

#-----------cheking duplicate values--------
 # customer table
 select customer_id,count(*) AS duplicates from customers
 group by customer_id
 having count(*)>1;
 # no duplicates
 
 # orders table
 select order_id,count(*) AS duplicates from orders
 group by order_id
 having count(*)>1;
 
 # products table
 select *from products;
  select product_id,count(*) AS duplicates from products
 group by product_id
 having count(*)>1;

# Total Number of customers
select *from customers;
select count(*) As Total_Events from customers;
# output = 200 customers

# Total NUmber of orders
select *from orders;
select  count(*) As Total_Orders from orders;
# ouput =300 orders

# Total No.of products
select *from products;
select count(*) AS Total_Products from products;
# Ouput = 60 products

# Total No.of order_items
select *from order_items;
select count(*) AS Total_order_items from order_items;
# Ouput = 400 order_items

#---------------------------- customer  analysis-------------------
select *from products;
select *from orders;
select *from customers;

# Gender wise no.of customers and there purchased amount
 select c.gender,count(c.gender) AS No_of_customers,sum(p.price) AS Total_Spend from customers c
  join orders o
 on c.customer_id=o.customer_id
  join order_items oi
 on oi.order_id=o.order_id
  join products p
 on p.product_id=oi.product_id
 group by c.gender
 order by Total_spend desc ;
# insight- MALE CUSTOMERS =134 FEMALE CUSTOMERS =150 OTHER = 116 HERE FEMALE CUSTOMERS ARE HIGH and also ther purchase amount is high 25,79,837/-
select *from customers;
select *from orders;

# 	TOP 5 MOST ORDERED CUSTOMERS
select c.customer_id,c.customer_name,count(order_id) AS NO_of_Orders from customers c
join orders o
using (customer_id)
group by customer_id
order by NO_of_Orders desc
limit 5;

# city wise orders and there Revenue
select c.city,count( distinct o.order_id)AS NO_of_Orders,sum(oi.quantity*price)AS Total_Revenue from customers c
join orders o
on c.customer_id=o.customer_id
join order_items oi
on oi.order_id=o.order_id
join products p
on p.product_id=oi.product_id
group by c.city
order by Total_Revenue desc;

# High orders customers from hyderabad city And high revenue From Kolkata

#---------------------------- order  analysis-------------------
select *from order_items;
# hoow many orders are delivered and shipped , processing and cancelled, returned and there revenue
select o.order_status,count( distinct o.order_id)AS NO_of_Orders,sum(oi.line_amount) AS total_Revenue from orders o
join order_items oi
on o.order_id=oi.order_id
group by o.order_status
order by NO_of_Orders desc;

# top 5 Returned products
select o.order_status,p.product_name,count(product_name) AS returned_products from orders o
join order_items oi
on o.order_id=oi.order_id
join products p
on p.product_id=oi.product_id
where o.order_status= "Returned"
group by p.product_name
order by returned_products desc limit 5;

# Averagae Order values of products
select product_name,avg(line_amount) as Avg_Ord_value from ecommerce_data
group by product_name;

# here i am creating Temporary table
 CREATE TEMPORARY TABLE ecommerce_data AS
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.order_date,
    o.order_status,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    oi.line_amount,
    p.product_name,
    p.category,
    p.brand
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON oi.order_id = o.order_id
JOIN products p
    ON p.product_id = oi.product_id;
    
#------------------------------------------- Product Analysis------------------------------------------
select *from products;
# i am using temporaray table 
# Top 5 Most revenue Geneerated products and there category
select product_name,sum(line_amount) As Total_Revenue,category  from ecommerce_data
group by product_name order by Total_revenue desc limit 5 ;
# insight -> USB cable product is generated high revenue and electronic category is generated high revenue

# Lowest revenue Geneerated products
select product_name,sum(line_amount) As Total_Revenue,category  from ecommerce_data
group by product_name order by Total_revenue asc limit 5 ;
# insihgt -> Pen set product is low revenue it belongs to stationery category


# low Rating [under 3.5] products and there brand ,category
 select product_name,brand,category,rating from products
 where rating <=3.5
 order by rating asc;
 
 select *from products;