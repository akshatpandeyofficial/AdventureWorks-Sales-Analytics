#DATA CLEANING OF PRODUCTS TABLE

select * from adv_product;

#checking Nulls
select 
sum(ProductKey is null) as ProductKey,
sum(ProductSubcategoryKey is null) as product_subcategory,
sum(ProductSKU is null) as productSKU,
sum(ProductName is null) as ProductName,
sum(ModelName is null) as ModelName,
sum(ProductDescription is null) as ProductDescription,
sum(ProductColor is null) as ProductColor,
sum(ProductSize is null) as ProductSize,
sum(ProductStyle is null) as ProductStyle,
sum(ProductCost is null) as ProductCost,
sum(ProductPrice is null) as ProductPrice
from adv_product  ;
-- Hence No Null Found

#Checking Data types -:

desc adv_product;
-- Hence no Inconsistent Data Types 


#Checking Duplicates
select * 
from adv_product
group by ProductKey, ProductSubcategoryKey, ProductSKU, ProductName, ModelName, ProductDescription, ProductColor, ProductSize, ProductStyle, ProductCost, ProductPrice
having count(*)>1;

-- Hence No Duplicate Found



































































