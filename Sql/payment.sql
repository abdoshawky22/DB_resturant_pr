CREATE TABLE PAYMENT (

Payment_ID INT PRIMARY KEY,
Order_ID INT,
Payment_Method Varchar(100),
Payment_Date date,
Total_Amount Decimal(10.2),

FOREIGN KEY(Order_ID)
   REFERENCES ORDERS(Order_ID)
);