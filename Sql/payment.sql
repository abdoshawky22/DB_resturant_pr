CREATE TABLE PAYMENT (

Payment_ID INT PRIMARY KEY,
Order_ID INT NOT NULL,
Payment_Method Varchar(100) NOT NULL,
Payment_Date Date NOT NULL,
Total_Amount Decimal(10.2) NOT NULL,

FOREIGN KEY(Order_ID)
   REFERENCES ORDERS(Order_ID)
);
