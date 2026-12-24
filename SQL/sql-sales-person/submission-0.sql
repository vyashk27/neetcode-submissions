With crim_ids as (
select o.sales_id
from company c
join orders o
on c.com_id = o.com_id
where c.name = 'CRIMSON'
)

select s.name from sales_person s
left join crim_ids cr
on s.sales_id = cr.sales_id
where cr.sales_id is null;