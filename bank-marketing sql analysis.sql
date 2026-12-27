CREATE DATABASE bank_marketing_project;
USE bank_marketing_project;
CREATE TABLE bank_marketing (
    age INT,
    job VARCHAR(50),
    marital VARCHAR(30),
    education VARCHAR(50),
    `default` VARCHAR(20),
    housing VARCHAR(20),
    loan VARCHAR(20),
    contact VARCHAR(20),
    month VARCHAR(15),
    day_of_week VARCHAR(15),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome VARCHAR(30),
`emp.var.rate` DECIMAL(10,3),
`cons.price.idx` DECIMAL(10,3),
`cons.conf.idx` DECIMAL(10,3),
euribor3m DECIMAL(10,3),
`nr.employed` DECIMAL(10,3),
    y VARCHAR(5)
);



-- QUESTION 1: How many total customer records are present in the dataset?
select count(*)
from bank_marketing;

-- QUESTION 2: How many customers subscribed to the term deposit, and how many did not subscribe?
select y,count(*) as no_of_customers
from bank_marketing
group by y;

-- QUESTION 3: What is the overall term deposit subscription rate in percentage?
select y,count(*)*100/(select count(*) from bank_marketing) as subscription_percentage
from bank_marketing
group by y;

-- QUESTION 4: Which job category has the highest term deposit subscription rate?
select job,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by job
order by subscription_rate desc;

-- QUESTION 5: Which age group has the highest term deposit subscription rate?
with cte as(select age,y, 
( 
CASE
WHEN age >= 18 AND age < 25 THEN 'Young'
WHEN age >= 25 AND age < 35 THEN 'Adults'
WHEN age >= 35 AND age < 56 THEN 'Middle-aged'
ELSE 'Senior'
END )AS age_group
from bank_marketing)
select age_group, count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from cte
group by age_group
order by subscription_rate desc;

-- QUESTION 6: Which education level has the highest term deposit subscription rate?
select education,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by education
order by subscription_rate desc;

-- QUESTION 7: Which marital status has the highest term deposit subscription rate?
select marital,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by marital
order by subscription_rate desc;

-- QUESTION 8: Which contact method has the highest term deposit subscription rate?
select contact,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by contact
order by subscription_rate desc;

-- QUESTION 9: During which month was the highest term deposit subscription rate recorded?
select month,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by month
order by subscription_rate desc;

-- QUESTION 10: How does the number of contacts made during the current campaign affect the term deposit subscription rate?
select campaign,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by campaign
order by campaign;

-- QUESTION 11: Which previous campaign outcome has the highest term deposit subscription rate?

select *
from bank_marketing;

select poutcome,count(case when y="yes" then 1 end )*100.0/count(*) as subscription_rate
from bank_marketing
group by poutcome
order by subscription_rate desc;


-- QUESTION 12: What is the average call duration for customers who subscribed and those who did not subscribe?

select avg(duration),y
from bank_marketing
group by y;

