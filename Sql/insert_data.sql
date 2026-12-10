insert into category
(category_name)
values
('appetizers'),
('pizza'),
('burger'),
('pasta'),
('desserts'),
('salads'),
('sea food'),
('main course'),
('hot drinks'),
('cold drinks');
insert into customer (full_name,phone,email,address)
values
('ahmed mohamed',"01121212121",'ahmed@gmail.com','zayed'),
('sara ali',"01012121122",'sara@gmail.com','maadi'),
('omar ebrahim' ,"01142444122",'omar@gmail.com','dokki'),
('youssef wael' ,"01122333333",'joe@gmail.com','maadi'),
('medhat mohamed' ,"01122555333",'medhat@gmail.com','6th of october'),
('gamal tamer' ,"01122767663",'gemy@gmail.com','6th of october'),
('habiba khaled' ,"01187877873",'habiba@gmail.com','madinty'),
('sophia mohamed' ,"01122123534",'sophia@gmail.com','6th of october'),
('wateen mohamed' ,"01234656677",'wateen@gmail.com','6th of october'),
('moamen sayed' ,"01565454223",'moamen@gmail.com','alexandria'),
('ream ibrahim' ,"01254332221",'ream@gmail.com','zayed'),
('amr khaled' ,"01129876563",'amr@gmail.com','maadi'),
('mazen ahmed' ,"01233578987",'mazen@gmail.com','cairo'),
('ahmed salem' ,"01233566745",'asalem@gmail.com','zayed');
insert into employee (full_name,position,salary,phone,hire_date)
values
('mohamed hassan','manager',25000.00,'01111111111','2021-7-12'),
('ahmed el shorbgy','chef',18000.00,'01222222222','2021-12-22'),
('omar el shabrawy','receptionist',15000.00,'01555555555','2022-5-19'),
('wael omar','waiter',10000.00,'01232323232','2023-5-27'),
('seif essam','waiter',8000.00,'01111117111','2026-6-7'),
('nour ramy','chef',16000.00,'01161111111','2025-7-16'),
('jomana','chef',17000.00,'01111111111','2024-11-24'),
('shreif kamel','cleaner',6000.00,'01432111111','2023-2-1'),
('ashraf akmal','cleaner',4500.00,'01231111111','2026-9-24');
insert into menu_item (item_name,description,price,category_id)
values
('french fries','crispy potato fries',55.00,1),
('onion rings','fried onion rings',60.00,1),
('margherita pizza','classic cheese pizza',180.00,2),
('pepperoni pizza','pepperoni and mozzarella',220.00,2),
('chicken ranch pizza','chicken with ranch',260.00,2),
('sea ranch pizza','seafood with ranch',280.00,2),
('Classic Beef Burger', 'Beef burger with fries', 170.00, 3),
('Chicken Burger', 'Crispy chicken burger', 160.00, 3),
('Chicken Alfredo', 'Creamy chicken pasta', 190.00, 4),
('Spaghetti Bolognese', 'Pasta with meat sauce', 200.00, 4),
('Chocolate Cake', 'Chocolate cake slice', 90.00, 5),
('Ice Cream', 'Vanilla ice cream', 70.00, 5),
('Caesar Salad', 'Chicken caesar salad', 120.00, 6),
('Greek Salad', 'Fresh vegetables with feta cheese', 110.00, 6),
('Grilled Shrimp', 'Grilled shrimp with rice', 280.00, 7),
('Fried Fish', 'Fried fish with fries', 240.00, 7),
('Grilled Chicken', 'Grilled chicken with rice', 210.00, 8),
('Mixed Grill', 'Kofta, kebab and chicken', 320.00, 8),
('Espresso', 'Hot espresso coffee', 45.00, 9),
('Cappuccino', 'Coffee with milk foam', 60.00, 9),
('Cola', 'Soft drink', 35.00, 10),
('Orange Juice', 'Fresh orange juice', 50.00, 10),
('Lemon Mint', 'Fresh lemon mint juice', 60.00, 10);

