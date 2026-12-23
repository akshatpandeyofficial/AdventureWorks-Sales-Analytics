select * from adv_returns;

-- Checking Data Types
desc adv_returns;

update adv_returns
set ReturnDate = str_to_date(ReturnDate, '%Y-%m-%d');

alter table adv_returns
modify column ReturnDate DATE;

-- CHanged datatype

-- Checking Nulls
select
sum(ReturnDate is null),
sum(TerritoryKey is null),
sum(ProductKey is null),
sum(ReturnQuantity is null)
from adv_returns;

-- Hence No NUlls

-- checking Duplicates
select * from adv_returns;

select * from adv_returns
group by ReturnDate, TerritoryKey, ProductKey, ReturnQuantity
having count(*)>1;
-- Hence No Duplicates

-- Checking Inconsistent Values
Select * from adv_returns
where TerritoryKey <=0
OR ProductKey <=0
 OR ReturnQuantity <=0;
-- hence No INconsistent Values

