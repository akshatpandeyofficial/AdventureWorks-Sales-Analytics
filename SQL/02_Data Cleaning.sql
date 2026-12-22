show tables;

#Customer 
desc adv_customer;

select* from adv_customer;

select Prefix from adv_customer;


#Inspecting Datatypes 
desc adv_customer;

#checking Nulls
Select
SUM(CustomerKey IS NULL) as CustomerKey,
SUM(Prefix IS NULL) as Prefix,
SUM(FirstName IS NULL) as first_name,
SUM(LastName IS NULL) as Last_Name,
SUM(MaritalStatus IS NULL) AS MaritalStatus,
SUM(Gender IS NULL) AS Gender,
SUM(EmailAddress IS NULL) AS EmailAddress,
SUM(AnnualIncome IS NULL) AS AnnualIncome,
SUM(TotalChildren IS NULL) AS TotalChildren,
SUM(EducationLevel IS NULL) AS EducationLevel,
SUM(Occupation IS NULL) AS Occupation,
SUM(HomeOwner IS NULL) AS HomeOwner
from adv_customer;

#Checking Values of Prefix with Null or Spaces 
select * from adv_customer
where Prefix is NULL 
or trim(prefix) = '';

#Updating records For Prefix as NULL
update adv_customer
set Prefix = NULL
where trim(Prefix)='';

select * from adv_customer;

#Checking Duplicates

select *,count(*) as Total from adv_customer
group by CustomerKey, Prefix, FirstName, LastName, BirthDate, MaritalStatus, Gender, EmailAddress, AnnualIncome, TotalChildren, EducationLevel, Occupation, HomeOwner
having count(*)>1;



























