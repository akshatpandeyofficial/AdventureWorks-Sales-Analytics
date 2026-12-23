select * from sales_2020;


-- Checking Nulls 
select 
sum(OrderDate is null) as OrderDate,
Sum(StockDate is null) as Stockdate,
sum(OrderNumber is null) as OrderNumber,
sum(ProductKey is null) as ProductKey,
sum(CustomerKey is null) as Customerkey,
sum(TerritoryKey is null) as TerritoryKey,
sum(OrderLineItem is null) as OrderLineItem,
sum(OrderQuantity is null) as OrderQuantity
from sales_2020;

-- Checking data Types
desc sales_2020;


select OrderNumber from sales_2020;

#Updating Values for Sales_2020 to Date Format
update sales_2020
set OrderDate= str_to_date(OrderDate, '%Y-%m-%d' ),
StockDate = str_to_date(StockDate, '%Y-%m-%d');

#Updating Column Structure to Date 
alter Table sales_2020
modify column OrderDate DATE,
modify Column StockDate DATE;


# checking Duplicates

select * from sales_2020
group by OrderDate, StockDate, OrderNumber, ProductKey,CustomerKey, TerritoryKey, OrderLineItem,OrderQuantity
having count(*)>1;


-- Hence Noone Has duplicate Values 

#checking Inconsistent Values

select * from sales_2020
where CustomerKey<=0;

select * from sales_2020
where OrderQuantity<=0;

select * from sales_2020
where OrderDate is null
or StockDate is null
or StockDate > OrderDate;

-- Hence No Incosistent Values