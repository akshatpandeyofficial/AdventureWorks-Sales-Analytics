select * from adv_customer; 

select * from adv_product;

select * from sales_2020;

select * from sales_2021;

select * from sales_2022;

select * from adv_territory;

select * from adv_returns;

select * from adv_discounts;

select * from product_category;

select * from product_subcategory;

select * from adv_calendar;


# Adding Primary Keys to all
Alter Table adv_customer
ADD constraint pk_customer
primary key (CustomerKey);

desc adv_customer;

Alter table adv_product
ADD constraint pk_product
PRIMARY KEY (ProductKey);

desc adv_product;

ALter table product_category
ADD constraint Pk_ProductCategorykey
PRIMARY KEY (ProductCategoryKey);

desc product_category;


alter table product_subcategory
add constraint pk_ProductSubcategoryKey
primary key (ProductSubcategoryKey);

desc product_subcategory;


alter table adv_territory
add constraint pk_Territory
primary key (SalesTerritoryKey);

desc adv_territory;

alter table adv_calendar
add constraint pk_calendar
primary key (Date_Text);

desc adv_Calendar;

ALTER TABLE adv_discounts
ADD CONSTRAINT pk_discounts
PRIMARY KEY (`Year`, ProductCategoryKey);

desc adv_discounts;


select * from adv_returns;

alter table adv_returns
add constraint pk_return
primary key (ReturnDate , TerritoryKey ,  ProductKey);

desc adv_returns;


select * from sales_2020;

alter Table sales_2020
add constraint pk_Sales_2020
primary key (OrderNumber,OrderLineItem);


alter table sales_2020
modify OrderNumber VARCHAR(20) NOT NULL;

desc sales_2020;


select * from sales_2021;
desc sales_2021;

alter table sales_2021
add constraint pk_2021
primary key (OrderNumber, OrderLineItem);

alter table sales_2021
modify Column OrderNumber varchar(20) NOT NULL;


select * from sales_2022;

alter table sales_2022
add constraint pk_2022
primary key (OrderNumber, OrderLineItem);

alter table sales_2022
modify column OrderNumber VARCHAR(20);

desc sales_2022;


# Establishing Foreign Keys 

-- Sales 2020

select * from Sales_2020;

alter table sales_2020
add Constraint fk_2020
foreign key (CustomerKey)
references adv_customer(Customerkey);

desc sales_2020;

show keys from sales_2020;
 
 alter table sales_2020
 add constraint foreignKey_2020
 Foreign Key (ProductKey)
 references adv_product(ProductKey);

 alter table sales_2020
 add constraint foreignTerritoryKey_2020
 Foreign Key (TerritoryKey)
 references adv_territory(SalesTerritoryKey);
 
alter table sales_2020
add constraint Fk_Date
Foreign Key (OrderDate)
references adv_calendar(Date_text);
 
 select * from sales_2020;

-- Sales 2021

Select * from sales_2021;

alter table sales_2021
add constraint fk_Customerkey
foreign key (CustomerKey)
references adv_customer(CustomerKey);

Alter table sales_2021
add constraint fk_ProductKey
foreign key (ProductKey)
references adv_product (ProductKey);

Alter table sales_2021
add constraint fk_Territory
foreign key (TerritoryKey)
references adv_territory (SalesTerritoryKey);

alter table sales_2021
add constraint Fk_Datee
Foreign Key (OrderDate)
references adv_calendar(Date_text);

desc sales_2021; 


-- Sales 2022

alter table sales_2022
add constraint fk_Customerkey_
foreign key (CustomerKey)
references adv_customer(CustomerKey);

Alter table sales_2022
add constraint fk_ProductKey_
foreign key (ProductKey)
references adv_product (ProductKey);

Alter table sales_2022
add constraint fk_Territory_
foreign key (TerritoryKey)
references adv_territory (SalesTerritoryKey);

alter table sales_2022
add constraint Fk_Dateee
Foreign Key (OrderDate)
references adv_calendar(Date_text);

desc sales_2022;

-- Returns

select * From adv_returns;

Alter table adv_returns
add constraint fk_ProductReturn
foreign key (ProductKey)
references adv_product (ProductKey);

Alter table adv_returns
add constraint fk_TerritoryReturn
foreign key (TerritoryKey)
references adv_territory (SalesTerritoryKey);

-- Products

select * from adv_product;

select * from product_subcategory;

alter table adv_product
add constraint fk_ProduductSub
foreign key (ProductSubcategoryKey)
references product_subcategory (ProductSubcategoryKey);


show keys from adv_product;


-- Product Subcategory

select * from product_subcategory;

alter table product_subcategory
add constraint fk_Category
foreign key (ProductCategoryKey)
references product_category (ProductCategoryKey);

-- Discount

select * from adv_discounts;

alter table adv_discounts
add constraint fk_productCategory
foreign key (ProductCategorykey)
references product_category (ProductCategoryKey);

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














