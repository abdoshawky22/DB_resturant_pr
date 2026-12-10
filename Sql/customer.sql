create table customer (
    customer_id serial primary key,
    full_name varchar(100) not null,
    phone varchar(20) not null,
        email varchar(255) unique,
    address text
);
