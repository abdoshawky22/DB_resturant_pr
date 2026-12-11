CREATE TABLE ORDER_DETAILS(
Order_Detail_ID  SERIAL PRIMARY KEY,
Order_ID INT NOT NULL,
Item_ID INT NOT NULL,

Quantity INT NOT NULL check (Quantity > 0),
Unit_Price DECIMAL(10,2) NOT NULL check (Unit_Price >= 0),
    constraint uq_order_item
    unique (order_id,item_id),
constraint fk_orderdetails_order
FOREIGN KEY (Order_ID)
    REFERENCES ORDERS(Order_ID),

constraint fk_orderdetails_item
FOREIGN KEY (Item_ID)	
    REFERENCES MENU_ITEM(Item_ID)
);
