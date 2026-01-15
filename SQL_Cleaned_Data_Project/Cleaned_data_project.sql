Select *
from customer_orders
limit 150;

-- Cleaning customer_name column
Select customer_name,
initcap(customer_name)
from customer_orders
where customer_name is not null;

-- Cleaning order_status column
select distinct order_status
from customer_orders;

select order_status,
Case
when lower(order_status) like '%delivered%' then 'Delivered'
when lower(order_status) like '%shipped%' then 'Shipped'
when lower(order_status) like '%pending%' then 'Pending'
when lower(order_status) like '%returned%' then 'Returned'
when lower(order_status) like '%refund%' then 'Refund'
Else 'other'
End as cleaned_order_status
from customer_orders;

-- Cleaning product_name column
select distinct product_name
from customer_orders;

select product_name,
Case
when lower(product_name) like '%apple watch%' then 'Apple Watch'
when lower(product_name) like '%macbook%' then 'Macbook'
when lower(product_name) like '%apple%' then 'Apple'
when lower(product_name) like '%samsung%' then 'Samsung'
Else 'other'
End as cleaned_product_name
from customer_orders;

-- Cleaning quantity column
select distinct quantity
from customer_orders;

select quantity,
Case
when lower(quantity) like '%3 pack%' then 3
when lower(quantity) like '%3 pacs%' then 3
when lower(quantity) like '%4 pacs%' then 4
when lower(quantity) like '%two%' then 2
when lower(quantity) like '%one%' then 'one'
Else quantity
End as cleaned_quantity
from customer_orders;

-- Removing dublicates
select *
from (select *,
row_number() over (partition by lower(email), lower(product_name) order by order_id) as rn
from customer_orders) t
where rn = 1;

-- Final process
with cleaned_data as (Select order_id,

-- Cleaning customer_name column
initcap(customer_name) as cleaned_customer_name, email,

-- Cleaning order_status column
Case
when lower(order_status) like '%delivered%' then 'Delivered'
when lower(order_status) like '%shipped%' then 'Shipped'
when lower(order_status) like '%pending%' then 'Pending'
when lower(order_status) like '%returned%' then 'Returned'
when lower(order_status) like '%refund%' then 'Refund'
Else 'other'
End as cleaned_order_status,

-- Cleaning product_name column
Case
when lower(product_name) like '%apple watch%' then 'Apple Watch'
when lower(product_name) like '%macbook%' then 'Macbook'
when lower(product_name) like '%apple%' then 'Apple'
when lower(product_name) like '%samsung%' then 'Samsung'
Else 'other'
End as cleaned_product_name,

-- Cleaning quantity column
Case
when lower(quantity) like '%3 pack%' then 3
when lower(quantity) like '%3 pacs%' then 3
when lower(quantity) like '%4 pacs%' then 4
when lower(quantity) like '%two%' then 2
when lower(quantity) like '%one%' then 'one'
Else quantity
End as cleaned_quantity
from customer_orders
where customer_name is not null
),
dedulicated_data as (
select *,
row_number() over (partition by lower(email), lower(cleaned_product_name) order by order_id) as rn
from cleaned_data
)

Select *
from dedulicated_data
where rn = 1;
