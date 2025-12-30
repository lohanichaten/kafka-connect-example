create table IF NOT EXISTS orders (
    order_id serial primary key,
    order_date timestamp not null,
    customer_name varchar(100) not null,
    amount decimal(10, 2) not null
);

insert into orders (order_date, customer_name, amount) values
    (now(), 'Alice', 50.00),
    (now(), 'Bob', 75.50),
    (now(), 'Charlie', 100.25);

