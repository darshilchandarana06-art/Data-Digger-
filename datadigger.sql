create database datadigger;
use datadigger;

create table customers (
customerid int primary key,
name varchar(50),
email varchar(100),
address varchar(100)
);

insert into customers values
(1,'Alice','alice@gmail.com','Surat'),
(2,'Rahul','rahul@gmail.com','Mumbai'),
(3,'Amit','amit@gmail.com','Ahmedabad'),
(4,'Priya','priya@gmail.com','Vadodara'),
(5,'Neha','neha@gmail.com','Rajkot');

select * from customers;

update customers
set address = 'Pune'
where customerid = 1;

select * from customers
where name = 'Alice';

create table orders (
orderid int primary key,
customerid int,
orderdate date,
totalamount decimal(10,2),
foreign key (customerid) references customers(customerid)
on delete cascade
);

insert into orders values
(1,1,'2026-12-01',2500),
(2,2,'2026-12-05',1500),
(3,3,'2026-12-08',3500),
(4,4,'2026-12-10',800),
(5,5,'2026-12-12',4500);

select * from orders;

select * from orders
where customerid = 1;

update orders
set totalamount = 3000
where orderid = 1;

select * from orders
where orderdate >= curdate() - interval 30 day;

select max(totalamount) from orders;

select min(totalamount) from orders;

select avg(totalamount) from orders;

create table products (
productid int primary key,
productname varchar(50),
price decimal(10,2),
stock int
);

insert into products values
(1,'Laptop',45000,10),
(2,'Mobile',15000,20),
(3,'Keyboard',800,15),
(4,'Mouse',500,25),
(5,'Monitor',12000,8),
(6,'Headphones',1800,0);

select * from products;

select * from products
order by price desc;

update products
set price = 16000
where productid = 2;

select * from products
where price between 500 and 2000;

select * from products
where price = (select max(price) from products);

select * from products
where price = (select min(price) from products);

delete from products
where stock = 0;

create table orderdetails (
orderdetailid int primary key,
orderid int,
productid int,
quantity int,
subtotal decimal(10,2),
foreign key (orderid) references orders(orderid)
on delete cascade,
foreign key (productid) references products(productid)
);

insert into orderdetails values
(1,1,1,1,45000),
(2,1,2,2,30000),
(3,2,3,2,1600),
(4,3,4,3,1500),
(5,4,5,1,12000),
(6,5,2,1,15000),
(7,5,3,2,1600);

select * from orderdetails;

select * from orderdetails
where orderid = 1;

select sum(subtotal) as total_revenue
from orderdetails;

select p.productname, sum(od.quantity) as total_quantity
from products p
join orderdetails od
on p.productid = od.productid
group by p.productid, p.productname
order by total_quantity desc
limit 3;

select count(*) as total_sales
from orderdetails
where productid = 2;

delete from orders
where orderid = 5;

delete from customers
where customerid = 5;
