create database Insuranceanalysis;
use Insuranceanalysis;
select*from brokerage;
select*from fees;
select*from budgets;
select*from invoice;
select*from meeting1;
select*from opportunity;
-- KPI 1 - Number of invoice by Account Executive
select Account_Executive,
		sum(case when income_class = "Cross Sell" then 1 else 0 end) as Cross_Sell_Count,
        sum(case when income_class = "New" then 1 else 0 end) as New_Count,
        sum(case when income_class = "Renewal" then 1 else 0 end) as Renewal_Count,
        sum(case when income_class = "-" then 1 else 0 end) as NULL_invoice_Count,
        count(Invoice_number) as invoice_count
from invoice
group by Account_Executive
order by Invoice_count desc;
-- KPI 2 - Yearly Meeting Count
select year(meeting_year) as Meeting_Year,
		count(*) as Meeting_count
from meeting1
group by year(Meeting_year);

        