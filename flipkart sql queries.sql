USE mydatabase;
select * from flipkart;

-- How does average selling price and rating vary by category?

select category,avg(price_after_discount) as avg_selling_price,avg(rating) as avg_rating
from  flipkart
group by category;

-- Which categories contribute the highest number of products?

select category,count(*) as products_counts
from  flipkart
group by category
order by products_counts desc;

-- Which categories offer the highest average discount?

select category,avg(discount_percent) as avg_discount
from  flipkart
group by category
order  by avg_discount desc;

-- What is the relationship between discount percentage and customer rating?

Select 
case
when discount_percent between 0 and 10 then "0-10%"
when discount_percent between 11 and 30 then "10-30%"
when discount_percent between 31 and 50 then "30-50%"
else ">50%"
end as discount_bucket,
avg(rating) as avg_rating
from flipkart
group by discount_bucket
order by discount_bucket;
 
-- How many products fall into each discount range (0–10%, 10–30%, 30–50%, >50%)?

select
case
when discount_percent between 0 and 10 then "0-10%"
when discount_percent between 11 and 30 then "10-30%"
when discount_percent between 31 and 50 then "30-50%"
else ">50%"
end as discount_range,
 count(*) as product
from flipkart
group by discount_range
order by product desc;

-- Which products are top-rated (≥4.5) at the lowest selling price?

select product_name,price,rating,price_after_discount
from flipkart 
where rating >= 4.5
order by price_after_discount limit 10; 

-- Which products are premium priced but underperforming in ratings?

Select f.product_name,f.category,f.price_after_discount,f.rating
from flipkart f
join (select category,
avg(price_after_discount) as avg_category_price
from flipkart
group by category
) c
on f.category = c.category
where f.price_after_discount > c.avg_category_price
and f.rating < 3.5;

-- Which products are priced above their category average?

Select f.product_name,f.price,f.category,f.price_after_discount
from flipkart f
join (select category,
avg(price_after_discount) as avg_category_price
from flipkart
group by category
) c
on f.category = c.category
where f.price_after_discount > c.avg_category_price;


-- What are the top 3 products per category by rating?

select category ,product_name,rating
from (select category ,product_name,rating,
dense_rank()over(partition by category order by rating desc) as rnk from flipkart) as t
 where rnk <=3
 order by product_name,rating desc;
 
 -- How do products rank by selling price within each category?
 
 Select product_name,price_after_discount,category,
dense_rank() over (partition by category order by price_after_discount desc) as rnk
from flipkart
order by category, rnk;

-- What percentage of products are heavily discounted (>40%)?

select 
(count(case when discount_percent >40 then 1 end)*100.0)
/count(*) as heavily_discounted_percentage
from flipkart;

-- Which products are ideal candidates for promotion based on price and rating?

Select f.product_name,f.category,f.price_after_discount,f.rating
from flipkart f
join (select category,
avg(price_after_discount) as avg_category_price
from flipkart
group by category
)c
on f.category = c.category
where f.price_after_discount < c.avg_category_price
and f.rating >= 4;

-- What are the overall business KPIs (total products, average selling price, average rating, average discount)?

Select COUNT(*) as total_products,
avg(price_after_discount) as avg_selling_price,
avg(rating) AS avg_rating,
avg(discount_percent) as avg_discount
from flipkart;

-- What percentage contribution does each category make to the total product count?

Select category,count(*) as product_count,
round(COUNT(*) * 100.0 / SUM(COUNT(*)) over (), 2) as percentage_contribution
from flipkart
group by category
order by percentage_contribution desc;



 
 
 
 