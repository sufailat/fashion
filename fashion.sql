use fashion;
select * from fash_cleaned3;
select product_id,category,brand,Current_Price from fash_cleaned3;

select top 10 * from fash_cleaned3;

select * from fash_cleaned3 where category= 'Tops';

select * from fash_cleaned3 where brand= 'zara';

select * from fash_cleaned3 order by Current_price desc;

select avg(Current_Price) as avg_price from fash_cleaned3;

select top 1* from fash_cleaned3 order by current_price desc;

select top 1* from fash_cleaned3 order by current_price;

select sum(stock_quantity) as totalstock from fash_cleaned3;

select category,count(*) as productcount from fash_cleaned3 group by category;

select category,avg(current_price) as avg from fash_cleaned3 group by category;

select brand, sum(stock_quantity) as stck from fash_cleaned3 group by brand;

select category,count(*) as prdcount from fash_cleaned3 group by category having count(*) >3;

select season,avg(Customer) as avg from fash_cleaned3  group by season;

select * from fash_cleaned3 where current_price >(select avg(current_price) from fash_cleaned3);

select * from fash_cleaned3 where stock_quantity <5;

select * from fash_cleaned3 where markdown_percentage >20;

select * from fash_cleaned3 where purchase_date > '2025-06-01';

select  Category,COUNT(*) AS ProductCount,(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM fash_cleaned3)) as Percentage from fash_cleaned3 group by  category;

select brand,avg(Customer) as customer_rating,avg(current_price) as currentprice from fash_cleaned3 group by  brand having avg(Customer) > 4.5;

select brand, sum(Current_Price * Stock_Quantity) as total_revenue from fash_cleaned3 group by  brand;




SELECT brand,
       AVG(Customer) AS customer_rating,
       AVG(current_price) AS currentprice
FROM fash_cleaned3
GROUP BY brand;

SELECT brand,
       AVG(Customer) AS customer_rating
FROM fash_cleaned3
GROUP BY brand
HAVING AVG(Customer) > 4.5;



