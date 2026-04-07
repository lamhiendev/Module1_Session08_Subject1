-- tạo bảng
create table order_detail (
	id serial primary key,
	order_id int,
	product_name varchar(100),
	quantity int,
	unit_price numeric
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES 
(1, 'Laptop Dell', 1, 15000000), -- 15 triệu
(1, 'Chuột không dây', 2, 250000),   -- 500k
(2, 'Bàn phím cơ', 1, 1200000),    -- 1.2 triệu
(2, 'Lót chuột', 3, 50000);        -- 150k

create or replace procedure calculate_order_total(in order_id_input int, out total NUMERIC)
as $$
begin 
	select sum(quantity * unit_price)
	into total
	from order_detail
	where order_id = order_id_input;
end;
$$ language plpgsql;

call calculate_order_total(1,NULL);