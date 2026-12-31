# creating View for All the sales 

Create view All_sales as 
select * from sales_2020
UNION ALL
select * from sales_2021
UNION ALL
select * from sales_2022;

select * from All_sales;


desc adv_product;

-- Total Revenue 

select round(sum(p.ProductPrice * s.OrderQuantity),2) as Total_revenue 
from all_sales s 
join adv_product p
on s.ProductKey = p.ProductKey;

# Total Revenue - 24914586.82


------------------------------------------

-- Total Quantity Sold

select * from all_sales;

select sum(OrderQuantity) as OrderSold from all_sales;
# total Quantity Sold - 84174

-------------------------------------------

-- Total Numbers of Orders

select * from all_sales;

select Count(Distinct OrderNumber) as Total_orders
from all_sales;

#total Orders - 25164

-------------------------------------------

-- Year Wise Revenue 

select* from all_sales;
select * from adv_product;

select year(s.OrderDate) as Sales_Year,
round(sum(p.ProductPrice * s.OrderQuantity),2) as Total_Revenue
from all_sales s
join adv_product p
on s.ProductKey = p.ProductKey
group by Year(s.OrderDate)
order by Total_Revenue desc;

-------------------------------------------

-- Top 10 Best Selling Products

select * from adv_product;
select * from all_sales;	


select p.ProductName, sum(s.OrderQuantity) as Total_Units_Sold
from all_sales s
join adv_product p
on p.ProductKey = s.ProductKey
group by p.ProductName, s.OrderQuantity
order by Total_units_Sold desc
LIMIT 10 ;

-------------------------------------------

-- Top 10 Revenue Generating Products

select p.ProductName , round(sum(p.ProductPrice * s.OrderQuantity),2) as Total_Revenue
from all_sales s 
join adv_product p 
on p.ProductKey = s.ProductKey
Group by p.ProductName
Order By Total_Revenue Desc
LIMIT 10;

-------------------------------------------

-- Best Performing Product Categories

select * from product_category;
select * from all_sales;
select * from product_subcategory;
select * from adv_product;


select pc.CategoryName,
round(sum(s.OrderQuantity * p.ProductPrice),5) as Total_revenue
from all_sales s
join adv_product p 
on s.ProductKey= p.ProductKey
join product_subcategory ps
on p.ProductSubcategoryKey = ps.ProductCategoryKey
join product_category pc
on pc.ProductCategoryKey = ps.ProductCategoryKey
group by pc.CategoryName, pc.ProductCategoryKey
order by Total_revenue Desc;

-------------------------------------------

-- Monthly Revenue trend 

select 
year(s.OrderDate) as Sales_year,
month(s.OrderDate) as Sales_month,
round(sum(s.OrderQuantity * p.ProductPrice),2) as MonthlyRevenue
from all_sales s
join adv_product p 
on s.ProductKey = p.ProductKey
Group by Sales_year, Sales_month
order by Sales_year, Sales_month desc;

-------------------------------------------

-- Top 10 Customer By Revenue 

select * from adv_customer;
select * from all_sales;


select c.CustomerKey,
concat(c.FirstName,'',c.LastName) as Customer_Name,
round(sum(s.OrderQuantity * p.ProductPrice),2) as Revenue
from all_sales s
join adv_customer c
on c.CustomerKey = s.CustomerKey
join adv_product p
on p.ProductKey = s.ProductKey
group by Customer_Name,c.customerKey
order by Revenue Desc
LIMIT 10;

-------------------------------------------

-- Territory wise Revenue 

select * from adv_territory;
select * from all_sales;

select t.SalesTerritoryKey,
round(sum(p.ProductPrice * s.OrderQuantity),2) as Revenue
from all_sales s
join adv_product p
on s.ProductKey = p.ProductKey
join adv_territory t
on t.SalesTerritoryKey = s.TerritoryKey
group by t.SalesTerritoryKey
order by Revenue desc;

-------------------------------------------

-- Average Order Value 

select * from all_sales;

select round(sum(p.ProductPrice * s.OrderQuantity)/ Count(Distinct s.OrderQuantity),2) as AVG_Order_Value
from all_sales s
join adv_product p
on p.ProductKey = s.ProductKey;


-------------------------------------------


-- Product Return analysis

select * from adv_returns;
select * from Adv_product;
select * from all_sales;

select p.ProductName,
sum(r.ReturnQuantity) as Return_Quantity
from adv_returns r
join adv_product p
on p.ProductKey = r.ProductKey
group by p.ProductName
order by Return_Quantity desc
LIMIT 10;


-------------------------------------------

































































