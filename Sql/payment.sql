CREATE TABLE PAYMENT (
Payment_ID SERIAL PRIMARY KEY,
Order_ID INT NOT NULL unique,
Payment_Method Varchar(100) NOT NULL check (Payment_Method in ('cash','credit card','debit card','instapay','wallet')) ,
Payment_Date Date NOT NULL,
Total_Amount Decimal(10.2) NOT NULL check(Total_Amount >=0),
constraint fk_payment_order
FOREIGN KEY(Order_ID)
   REFERENCES ORDERS(Order_ID)
);
