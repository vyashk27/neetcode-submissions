-- Write your query below
Select name from customers where id not in (select c.id from
customers c 
inner join orders o 
on c.id = o.customer_id);