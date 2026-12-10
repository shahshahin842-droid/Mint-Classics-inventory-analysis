
select count(*) as total_warehouse
from warehouses;

select count(*) as total_product_lines
from productlines;


select
    p.productCode,
    p.productName,
    sum(od.quantityOrdered) as total_units_sold
from products p
join orderdetails od
    on p.productCode = od.productCode
group by
    p.productCode,
    p.productName
order by total_units_sold desc;


select * from warehouses
order by warehousecode;

-- How many products are stored in each warehouse

select warehousecode,
count(*) as number_of_products,
sum(quantityinstock) as total_inventory
from products
group by warehousecode
order by total_inventory desc;



-- Which product lines are stored in each warehouse

select warehousecode,productline,
count(*) as number_of_product,
sum(quantityinstock) as total_inventory
from products
group by warehousecode,productline
order by warehousecode,total_inventory desc;


-- inventory percentage
select
    warehouseCode,
    sum(quantityInStock) as total_inventory,
   round(
        sum(quantityInStock) * 100.0 /
        (select sum(quantityInStock) from products),
        2
    ) as inventory_percentage
from products
group by warehouseCode
order by inventory_percentage desc;

-- Compare inventory with sales
select
    p.warehouseCode,
    sum(p.quantityInStock) as total_inventory,
    sum(s.total_units_sold) as total_units_sold
from products p
join (
    select
        productCode,
        SUM(quantityOrdered) as total_units_sold
    from orderdetails
    group by productCode
) s
    on p.productCode = s.productCode
group by p.warehouseCode
order by total_inventory desc;



-- Which warehouse has the most slow-moving inventory?
select
    p.productCode,
    p.productName,
    p.warehouseCode,
    p.quantityInStock,
    coalesce(SUM(od.quantityOrdered), 0) as total_units_sold
from products p
left join orderdetails od
    on p.productCode = od.productCode
group by
    p.productCode,
    p.productName,
    p.warehouseCode,
    p.quantityInStock
order by total_units_sold ;



-- How much additional inventory can each warehouse accommodate

select
    w.warehouseCode,
    w.warehouseName,
    w.warehousePctCap,
    sum(p.quantityInStock) AS current_inventory,
    round(
        sum(p.quantityInStock) / (w.warehousePctCap / 100),
        0
    ) as estimated_capacity,
    round(
       sum(p.quantityInStock) / (w.warehousePctCap / 100)
        - sum(p.quantityInStock),
        0
    ) as available_capacity
from warehouses w
join products p
   on w.warehouseCode = p.warehouseCode
group by
    w.warehouseCode,
    w.warehouseName,
    w.warehousePctCap
order by available_capacity desc;


    
-- How much does each D product actually sell
select count(*) as products_FROM_D from products 
where warehouseCode = "d";
select
    p.productCode,
    p.productName,
    p.productLine,
    p.quantityInStock,
    coalesce(SUM(od.quantityOrdered), 0) as total_units_sold
from products p
left join orderdetails od
    on p.productCode = od.productCode
where p.warehouseCode = 'd'
group by
    p.productCode,
    p.productName,
    p.productLine,
    p.quantityInStock
order by total_units_sold desc;


-- How much inventory is D holding relative to how much it sells

select
    p.warehouseCode,
   sum(p.quantityInStock) as total_inventory,
    coalesce(sum(s.total_units_sold), 0) as total_units_sold,
    round(
       sum(p.quantityInStock) /
        nullif(sum(s.total_units_sold), 0),
        2
    ) as inventory_to_sales_ratio
from products p
left join (
    select
        productCode,
        sum(quantityOrdered) as total_units_sold
    from orderdetails
    group by productCode
) s
on p.productCode = s.productCode
group by p.warehouseCode
order by inventory_to_sales_ratio desc;

-- If we close D, can C accommodate D's inventory
select
    c.warehouseCode as receiving_warehouse,
    c.warehouseName,
    round(
        sum(c_p.quantityInStock) /
        (c.warehousePctCap / 100),
        0
    ) as estimated_capacity,
    sum(c_p.quantityInStock) as current_inventory,
   round(
       sum(c_p.quantityInStock) /
        (c.warehousePctCap / 100)
        - sum(c_p.quantityInStock),
        0
    ) AS available_capacity,
    (
        select sum(quantityInStock)
        from products
        where warehouseCode = 'd'
    ) as warehouse_d_inventory
from warehouses c
join products c_p
    on c.warehouseCode = c_p.warehouseCode
where c.warehouseCode = 'c'
group by
    c.warehouseCode,
    c.warehouseName,
    c.warehousePctCap;


