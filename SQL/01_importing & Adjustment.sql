create database Adv_analytics;
use Adv_analytics;

CREATE TABLE adv_calendar (
    Date_Text VARCHAR(20)
);

LOAD DATA LOCAL INFILE
'C:/Users/AKSHAT/Desktop/Data analyst Projects/AdventureWorks Sales Analytics/Raw/AdventureWorks Calendar Lookup.csv'
INTO TABLE adv_calendar
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Date_Text);


SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';