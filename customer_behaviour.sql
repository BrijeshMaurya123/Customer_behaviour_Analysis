use customer_behaviour

SELECT top 20 * FROM customer ;


--Q1 what is the total revenue genrated by male vs female customers
select gender, SUM(purchase_amount) as revenue
from customer
group by gender;

--Q2 which customers used a discount but still spent more then average purchase amount

select customer_id,purchase_amount
from customer 
where discount_applied ='Yes' and purchase_amount >= (select AVG(purchase_amount) from customer)


--Q3 which are the top 5 products  with highest average review rating

select top 5  item_purchased, AVG(review_rating) As 'average review rating' from customer 
group by item_purchased
order by AVG(review_rating) desc;


--Q4 compare the average purchase Amounts between Standards and Express Shipping

select shipping_type,Avg(purchase_amount) as 'average purchase Amounts' from customer 
where shipping_type IN ('Express' ,'Standard')
Group by  shipping_type;


--Q5 Do  subsrcriber customers spend more? Compare average spend  and total revenue between subscriber and not subscriber

Select Subscription_status,Count(customer_id) As 'total Customer', AVG(purchase_amount) As' average spend' , Sum(purchase_amount) As 'total revenue' from customer 
group by Subscription_status

--Q6 Which 5 produts have the hghest percentage of purchase with discounts applied

select top 5 item_purchased, count(*) As 'total_purchase',
Sum(
	Case 
		when discount_applied ='Yes' Then 1
		ELSE 0
	END
) *100.0/count(*) As discount_perctange
from customer
Group by item_purchased
Order by discount_perctange DESC;

--Q7 Segment customers into new, Returning and loyal based on their total number of pervious purchases , and 
--show the count of each segment

Select 
customer_segment, count(*) AS Customer_count from

(
select
	customer_id,
	Case
		WHEN previous_purchases = 1 Then 'New'
		When previous_purchases Between 2 And 10 Then 'Returning'
		Else'Loyal'
	End As Customer_segment

	From customer
) As Segmented_customers

Group by Customer_segment

--Q8 what are the top 3 most purchased product wthin each Category

With Product_Ranking As (
Select category , item_purchased,
count(*) As total_purchase ,

Row_Number() Over(
	PARTITION By category 
	Order By Count(*) Desc
) As rank_Num
From customer
group by category, item_purchased
)
Select category, item_purchased, total_purchase from Product_Ranking
where rank_Num <=3;

--Q9 Are customers who are repeat  buyers (more then 5 previous purchase ) also like to subscribe

select subscription_status, count(*) As 
Customer_count
from customer
where previous_purchases >5
group by subscription_status

--Q10 what is the revenue contribution of each age group

Select age_group,
Sum(purchase_amount) As total_revenue
from customer
group by age_group
order by total_revenue DEsc;
