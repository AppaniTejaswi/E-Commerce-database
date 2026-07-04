-- Categories
INSERT INTO categories VALUES
(1,'Electronics'),
(2,'Fashion'),
(3,'Home & Kitchen'),
(4,'Books'),
(5,'Sports');

-- Customers
INSERT INTO customers VALUES
(1,'Rahul','Sharma','rahul@gmail.com','9876543210','Hyderabad','Telangana','2024-01-10'),
(2,'Priya','Reddy','priya@gmail.com','9876543211','Bengaluru','Karnataka','2024-01-15'),
(3,'Amit','Kumar','amit@gmail.com','9876543212','Delhi','Delhi','2024-02-01'),
(4,'Sneha','Patil','sneha@gmail.com','9876543213','Mumbai','Maharashtra','2024-02-12'),
(5,'Arjun','Singh','arjun@gmail.com','9876543214','Jaipur','Rajasthan','2024-03-05'),
(6,'Anjali','Verma','anjali@gmail.com','9876543215','Pune','Maharashtra','2024-03-10'),
(7,'Rohan','Das','rohan@gmail.com','9876543216','Kolkata','West Bengal','2024-03-20'),
(8,'Kiran','Naik','kiran@gmail.com','9876543217','Hyderabad','Telangana','2024-04-01'),
(9,'Divya','Nair','divya@gmail.com','9876543218','Kochi','Kerala','2024-04-12'),
(10,'Manoj','Yadav','manoj@gmail.com','9876543219','Lucknow','Uttar Pradesh','2024-04-20');

-- Products
INSERT INTO products VALUES
(101,'Laptop',1,65000,20),
(102,'Smartphone',1,30000,50),
(103,'Headphones',1,2500,100),
(104,'T-Shirt',2,800,200),
(105,'Shoes',2,2500,80),
(106,'Mixer Grinder',3,4500,40),
(107,'Cookware Set',3,3500,35),
(108,'SQL Book',4,700,120),
(109,'Python Book',4,900,100),
(110,'Football',5,1200,60);

-- Orders
INSERT INTO orders VALUES
(1001,1,'2024-05-01','Delivered'),
(1002,2,'2024-05-03','Delivered'),
(1003,3,'2024-05-05','Pending'),
(1004,4,'2024-05-06','Delivered'),
(1005,5,'2024-05-08','Cancelled'),
(1006,6,'2024-05-10','Delivered'),
(1007,7,'2024-05-11','Pending'),
(1008,8,'2024-05-12','Delivered'),
(1009,9,'2024-05-14','Delivered'),
(1010,10,'2024-05-15','Delivered');

-- Order Items
INSERT INTO order_items VALUES
(1,1001,101,1,65000),
(2,1002,102,1,30000),
(3,1003,108,2,700),
(4,1004,105,1,2500),
(5,1005,104,3,800),
(6,1006,106,1,4500),
(7,1007,109,1,900),
(8,1008,103,2,2500),
(9,1009,110,1,1200),
(10,1010,107,1,3500);

-- Payments
INSERT INTO payments VALUES
(1,1001,'UPI','2024-05-01',65000),
(2,1002,'Card','2024-05-03',30000),
(3,1003,'UPI','2024-05-05',1400),
(4,1004,'Cash','2024-05-06',2500),
(5,1005,'Card','2024-05-08',2400),
(6,1006,'UPI','2024-05-10',4500),
(7,1007,'Card','2024-05-11',900),
(8,1008,'UPI','2024-05-12',5000),
(9,1009,'Cash','2024-05-14',1200),
(10,1010,'Card','2024-05-15',3500);

-- Employees
INSERT INTO employees VALUES
(1,'Ravi Kumar','Sales',55000),
(2,'Meena Sharma','Support',45000),
(3,'Suresh Reddy','Finance',70000),
(4,'Anita Singh','HR',60000),
(5,'Karthik Rao','IT',80000);

-- Shippers
INSERT INTO shippers VALUES
(1,'Blue Dart',2),
(2,'Delhivery',3),
(3,'DTDC',4),
(4,'India Post',6),
(5,'Ekart',2);
