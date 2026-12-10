CREATE TABLE ORDERS(
Order_ID SERIAL PRIMARY KEY,
Order_Date Date NOT NULL,
Order_Status Varchar(100) NOT NULL,

Customer_ID INT NOT NULL,
Employee_ID INT NOT NULL,
Table_ID INT NOT NULL,
constraint fk_order_customer
FOREIGN KEY (Customer_ID)
    REFERENCES CUSTOMER(Customer_ID),
constraint fk_order_employee
FOREIGN KEY (Employee_ID)
    REFERENCES Employee(Employee_ID),
constraint fk_order_table
FOREIGN KEY (Table_ID)
    REFERENCES RESTAURANT_TABLE(Table_ID)
);
