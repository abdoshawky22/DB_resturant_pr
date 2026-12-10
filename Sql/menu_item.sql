create table menu_item (
    item_id serial primary key,
    item_name varchar(100) not null unique,
    description text,
    price decimal(10,2) not null check (price>0),
    category_id int not null,
    constraint fk_category
    foreign key (category_id)
    references category(category_id)
);