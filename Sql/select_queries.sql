select*from customer;
select*from employee;
select*from category;
select*from menu_item;
select*from restaurant_table;
select*from orders;
select*from order_details;
select*from payment;
select*from restaurant_table where status ='available';          --get available tables
select*from employee where position ='waiter';                   --get the waiter only 
select*from menu_item where price < 200;                         --get the food wich its price under 200
select*from menu_item order by price desc;                       --order the food from the highest price to the lower price
select*from payment where payment_method ='cash';                --only the orders that will be paid cash
select count(*) as total_customers from customer;               --counts all the customers
select count(*) as total_orders from orders;                     --counts all the orders 
select sum(total_amount) as total_revenue from payment;          --calculate all the revenue 
select sum(salary) as total_salaries from employee;              --calculate all the salaries of the employees
