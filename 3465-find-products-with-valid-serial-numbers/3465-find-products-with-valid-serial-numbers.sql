# Write your MySQL query statement below
select product_id , product_name , description from products
where REGEXP_LIKE(
    description COLLATE utf8mb3_bin,
    '(^|[^A-Za-z0-9])SN[0-9]{4}-[0-9]{4}([^A-Za-z0-9]|$)')
order by product_id asc ;