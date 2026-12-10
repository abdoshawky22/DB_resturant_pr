CREATE TABLE ORDERS(
Order_ID INT PRIMARY KEY,
Order_Date Date,
Order_Status Varchar(100),

Customer_ID INT,
Employee_ID INT,
Table_ID INT,

FOREIGN KEY (Customer_ID)
    REFERENCES CUSTOMER(Customer_ID),

FOREIGN KEY (Employee_ID)
    REFERENCES Employee(Employee_ID),

FOREIGN KEY (Table_ID)
    REFERENCES RESTAURANT_TABLE(Table_ID)
);