create table ss9_lt3.products (
    product_id serial primary key ,
    category_id int,
    price numeric,
    stock_quantity int
);

--1
create index idx_category on ss9_lt3.products using btree (category_id);

cluster ss9_lt3.products using idx_category;

--2
create index idx_price on ss9_lt3.products using btree (price);

--3
select * from ss9_lt3.products where category_id= 2
order by price;
--giải thích:
/*
giúp tìm nhanh các hàng có category_id = 2 do dữ liệu đc sắp xếp vật lý(cluster)
sử dụng chỉ  mục price để lấy dữ liệu đã sắp xếp, tránh chi phí sắp xếp lại
*/
