USE fleximart_dw;



INSERT INTO dim_date VALUES
(20240101,'2024-01-01','Monday',1,1,'January','Q1',2024,false),
(20240102,'2024-01-02','Tuesday',2,1,'January','Q1',2024,false),
(20240103,'2024-01-03','Wednesday',3,1,'January','Q1',2024,false),
(20240104,'2024-01-04','Thursday',4,1,'January','Q1',2024,false),
(20240105,'2024-01-05','Friday',5,1,'January','Q1',2024,false),
(20240106,'2024-01-06','Saturday',6,1,'January','Q1',2024,true),
(20240107,'2024-01-07','Sunday',7,1,'January','Q1',2024,true),
(20240108,'2024-01-08','Monday',8,1,'January','Q1',2024,false),
(20240109,'2024-01-09','Tuesday',9,1,'January','Q1',2024,false),
(20240110,'2024-01-10','Wednesday',10,1,'January','Q1',2024,false),
(20240111,'2024-01-11','Thursday',11,1,'January','Q1',2024,false),
(20240112,'2024-01-12','Friday',12,1,'January','Q1',2024,false),
(20240113,'2024-01-13','Saturday',13,1,'January','Q1',2024,true),
(20240114,'2024-01-14','Sunday',14,1,'January','Q1',2024,true),
(20240115,'2024-01-15','Monday',15,1,'January','Q1',2024,false),

(20240201,'2024-02-01','Thursday',1,2,'February','Q1',2024,false),
(20240202,'2024-02-02','Friday',2,2,'February','Q1',2024,false),
(20240203,'2024-02-03','Saturday',3,2,'February','Q1',2024,true),
(20240204,'2024-02-04','Sunday',4,2,'February','Q1',2024,true),
(20240205,'2024-02-05','Monday',5,2,'February','Q1',2024,false),
(20240206,'2024-02-06','Tuesday',6,2,'February','Q1',2024,false),
(20240207,'2024-02-07','Wednesday',7,2,'February','Q1',2024,false),
(20240208,'2024-02-08','Thursday',8,2,'February','Q1',2024,false),
(20240209,'2024-02-09','Friday',9,2,'February','Q1',2024,false),
(20240210,'2024-02-10','Saturday',10,2,'February','Q1',2024,true),
(20240211,'2024-02-11','Sunday',11,2,'February','Q1',2024,true),
(20240212,'2024-02-12','Monday',12,2,'February','Q1',2024,false),
(20240213,'2024-02-13','Tuesday',13,2,'February','Q1',2024,false),
(20240214,'2024-02-14','Wednesday',14,2,'February','Q1',2024,false);


INSERT INTO dim_product (product_id, product_name, category, subcategory, unit_price) VALUES
('P001','Laptop Pro','Electronics','Laptop',50000),
('P002','Smartphone X','Electronics','Mobile',30000),
('P003','Bluetooth Headphones','Electronics','Audio',5000),
('P004','LED TV','Electronics','Television',40000),
('P005','Gaming Mouse','Electronics','Accessories',2500),

('P006','Running Shoes','Fashion','Footwear',4000),
('P007','Jeans','Fashion','Clothing',2500),
('P008','Jacket','Fashion','Clothing',6000),
('P009','Sneakers','Fashion','Footwear',3500),
('P010','T-Shirt','Fashion','Clothing',1500),

('P011','Office Chair','Home','Furniture',12000),
('P012','Dining Table','Home','Furniture',30000),
('P013','Bed Mattress','Home','Bedding',25000),
('P014','Curtains','Home','Decor',4000),
('P015','Wall Clock','Home','Decor',2000);


INSERT INTO dim_customer (customer_id, customer_name, city, state, customer_segment) VALUES
('C001','Rahul Sharma','Bangalore','Karnataka','Retail'),
('C002','Priya Patel','Mumbai','Maharashtra','Retail'),
('C003','Amit Kumar','Delhi','Delhi','Corporate'),
('C004','Sneha Reddy','Hyderabad','Telangana','Retail'),
('C005','Vikram Singh','Mumbai','Maharashtra','Corporate'),
('C006','Anjali Mehta','Bangalore','Karnataka','Retail'),
('C007','Ravi Verma','Delhi','Delhi','Retail'),
('C008','Neha Gupta','Hyderabad','Telangana','Retail'),
('C009','Suresh Iyer','Bangalore','Karnataka','Corporate'),
('C010','Pooja Nair','Mumbai','Maharashtra','Retail'),
('C011','Karan Malhotra','Delhi','Delhi','Corporate'),
('C012','Divya Rao','Hyderabad','Telangana','Retail');


INSERT INTO fact_sales
(date_key, product_key, customer_key, quantity_sold, unit_price, discount_amount, total_amount)
VALUES
(20240101,1,1,2,50000,0,100000),
(20240102,2,2,1,30000,2000,28000),
(20240103,3,3,3,5000,0,15000),
(20240104,4,4,1,40000,5000,35000),
(20240105,5,5,4,2500,0,10000),

(20240106,6,6,2,4000,0,8000),
(20240107,7,7,3,2500,500,7000),
(20240108,8,8,1,6000,0,6000),
(20240109,9,9,2,3500,0,7000),
(20240110,10,10,4,1500,0,6000),

(20240111,11,11,1,12000,2000,10000),
(20240112,12,12,1,30000,3000,27000),
(20240113,13,1,1,25000,0,25000),
(20240114,14,2,3,4000,0,12000),
(20240115,15,3,2,2000,0,4000),

(20240201,1,4,1,50000,5000,45000),
(20240202,2,5,2,30000,0,60000),
(20240203,3,6,4,5000,0,20000),
(20240204,4,7,1,40000,0,40000),
(20240205,5,8,5,2500,0,12500),

(20240206,6,9,3,4000,0,12000),
(20240207,7,10,2,2500,0,5000),
(20240208,8,11,1,6000,0,6000),
(20240209,9,12,4,3500,0,14000),
(20240210,10,1,6,1500,0,9000),

(20240211,11,2,2,12000,2000,22000),
(20240212,12,3,1,30000,0,30000),
(20240213,13,4,1,25000,0,25000),
(20240214,14,5,2,4000,0,8000),
(20240201,15,6,3,2000,0,6000),

(20240202,1,7,1,50000,0,50000),
(20240203,2,8,1,30000,0,30000),
(20240204,3,9,2,5000,0,10000),
(20240205,4,10,1,40000,5000,35000),
(20240206,5,11,3,2500,0,7500),
(20240207,6,12,2,4000,0,8000),
(20240208,7,1,4,2500,0,10000),
(20240209,8,2,1,6000,0,6000),
(20240210,9,3,2,3500,0,7000);
