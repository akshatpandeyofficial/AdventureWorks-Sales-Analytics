Select * from adv_calendar;


desc adv_calendar;


update adv_calendar
set Date_text = str_to_date(Date_text, '%d-%m-%Y');


alter table adv_calendar
modify column Date_Text DATE;