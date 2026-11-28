create database Dmart_Sales ;

use Dmart_Sales ;

select * from dmart_sales ;

-- Q1 What are the total sales, total profit, number of invoices and number of customers?

select round(sum(Net_Amount),2) as Total_Sales , 
round(sum(profit),2) as Total_Profit , 
count(Invoice_id) as Total_Invoices , 
Count( distinct case when customer_id <> 'guest' then customer_id end ) as Total_Customers
from dmart_sales ;

-- Q2 What is the average invoice value?

select  avg(Invoice_Total) as Average_Invoice
from ( select Invoice_id , sum(Net_Amount) as Invoice_Total
from dmart_sales 
group by Invoice_id )  t;

-- Q3 Which payment mode is used most, and what is each one's share of sales? 

select coalesce(Payment_Mode , 'unknown') as payment_method ,
         count(  distinct Invoice_id) as Incoice_id ,
         round(sum(Net_Amount),2)  as Sales,
         round(sum(Net_Amount) * 100.0 / sum(sum(net_amount)) over() , 2 ) Sales_Shares
         
from dmart_sales
group by coalesce(Payment_Mode , 'unknown')
order by Sales desc  ;

-- Q4 What are the sales, profit and margin % by category?

select category , round(sum(Net_Amount),2) Total_Sales , 
round(sum(profit),2) as Total_profit , 
round(sum(profit) * 100.0 / sum(Taxable_value) , 2 ) as Margin_pct 
from dmart_sales
group by category 
order by Total_Sales desc ;

-- Q5 Which are the top 10 products by revenue? 

select product_name , sum(net_amount) Total_amount
from dmart_sales
group by product_name
order by Total_amount desc 
limit 10 ;

-- Q6 What are the monthly sales and profit?

select month,
sum(Net_amount) AS Total_Sales,
sum(Profit) As Total_Profit
from dmart_sales
group by month ;

-- Q7 Do weekends sell more than weekdays? Compare the average daily sales.

select case when Day_Of_Week In ('Saturday', 'sunday')  then 'weekend' else 'weekday' end as Day_Type,
round(sum(Net_Amount),2) as Total_Sales,
round(count(Invoice_date),2) as Days,
round(sum(net_Amount) / count(Invoice_date) ,2 ) as Avg_daily_Sales
from dmart_sales 
group by Day_Type ;

-- Q8 Which categories have a profit margin below 5%? 

select category ,
round(sum(profit) *100.0 / sum(Taxable_value) ,2  ) as Marigin_pct 
from dmart_sales
group by category 
having Marigin_pct < 5
order by  Marigin_pct ;

-- Q9 Which products are making a loss? 

select product_name , round(sum(profit) ,2 ) as Total_Profits
from dmart_sales
group by  product_name 
having sum(profit) < 0 
order by Total_Profits ;

-- Q10 How do individual stores perform? Compare total sales and total profit by store.


SELECT
    store_id,
    store_name,
    city,
    ROUND(SUM(net_amount), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM dmart_sales
GROUP BY store_id, store_name, city
ORDER BY Total_Sales DESC;



         

