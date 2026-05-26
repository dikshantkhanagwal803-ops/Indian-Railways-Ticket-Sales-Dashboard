1. Total Revenue
-----------------
select SUM(ticket_price) as total_revenue
from train_ticket_sales

2. Revenue by Coach Type
------------------------
select coach_type,
     sum(ticket_price) as total_revenue
from train_ticket_sales
group by coach_type
order by total_revenue DESC;

3. Most Popular Source Stations
------------------------------

select source_station, 
       count(*) AS total_tickets
from train_ticket_sales
group by source_station
order by total_tickets desc;

4. Top Revenue Routes
----------------------

select route, sum(ticket_price) as total_revenue
from train_ticket_sales
group by route
order by total_revenue desc
limit 10;

5. Payment Mode Analysis
------------------------

select payment_mode,
       count(*) as payment_type,
       sum(ticket_price) as revenue
from train_ticket_sales
group by payment_mode

6. Average Ticket Price by Coach
--------------------------------

select coach_type, 
       avg(ticket_price) as avg_ticket
from train_ticket_sales
group by coach_type;

7. Passenger Age Group Analysis
----------------------------------
select
case
when passenger_age < 18 then 'child'
when passenger_age < 40 then 'young adult'
when passenger_age < 80 then 'adult'
else "senior"
end as age_groups,
count(*) as passanger
from train_ticket_sales
group by age_groups;

8. Monthly Revenue Trend
-----------------------

select month, 
	sum(ticket_price) as total_revenue
from train_ticket_sales
group by month

9. Daily Booking Trend
----------------------
select dayname(sale_date) as days,
count(*) as tickets
from train_ticket_sales
group by days

10. Highest Revenue Coach Type
-------------------------

select coach_type, sum(ticket_price) as revenue
from train_ticket_sales
group by coach_type
order by revenue desc
limit 1;

11. Digital Payment Adoption Rate
----------------------------------

select YEAR(sale_date) as year,

count(case
	when payment_mode in ('UPI','Card','Net Banking')
	then 1
end) as digital_payment,
count(*) as total_transaction,

round(
      count(case
	when payment_mode in ('UPI','Card','Net Banking')
    then 1
end) * 100.0/ count(*),
2) as digital_payment_adoption_rate

FROM train_ticket_sales
GROUP BY YEAR(Sale_Date)
ORDER BY year;

12. Top Routes Ranked by Revenue
--------------------------------
select route,
sum(ticket_price) as revenue,

rank() over (
order by sum(ticket_price) desc
) AS revenue_rank
FROM train_ticket_sales
GROUP BY route;

13. Passenger Segmentation — Revenue by Age Group & Class
--------------------------------------------------------
select
case
when passenger_age < 18 then 'child'
when passenger_age < 40 then 'young adult'
when passenger_age < 80 then 'adult'
else "senior"
end as age_groups,
coach_type, 
sum(ticket_price) as revenue,
COUNT(*) AS total_passengers
from train_ticket_sales
group by age_groups, coach_type
order by revenue desc;

















