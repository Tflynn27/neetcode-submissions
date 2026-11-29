-- Write your query below

select c.customer_id, customer_name
from orders o left join customers c on o.customer_id = c.customer_id
group by c.customer_id, customer_name
having sum(case 
when product_name like 'A%'
then 1 
else 0 
end) > 0 and
sum(case 
when product_name like 'B%'
then 1 
else 0 
end) > 0 and 
sum(case
when product_name like 'C%'
then 1
else 0
end) = 0 
order by customer_name ; 


