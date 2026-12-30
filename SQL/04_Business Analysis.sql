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

SELECT
    pc.CategoryName,
    ROUND(SUM(p.ProductPrice * s.OrderQuantity), 2) AS Total_Revenue
FROM all_sales s
JOIN adv_product p
    ON s.ProductKey = p.ProductKey
JOIN product_subcategory ps
    ON p.ProductSubcategoryKey = ps.ProductSubcategoryKey
JOIN product_category pc
    ON ps.ProductCategoryKey = pc.ProductCategoryKey
GROUP BY pc.ProductCategoryKey, pc.CategoryName
ORDER BY Total_Revenue DESC;

















































































