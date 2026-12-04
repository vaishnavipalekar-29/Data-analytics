CREATE database Supermarket_billing_system;
use Supermarket_billing_system;

show databases;

desc customers;
desc products;
desc categories;
desc sales;
desc saleitems;
desc discounts;

-- customers
create table customers (
CustomerID INT Primary Key,
firstname varchar (50) not null,
Lastname varchar (50) not null,
Email varchar(25),
phone_number varchar (15) UNIQUE  ,
Registration_date DATE
);

-- products

create table Products (
ProductID int primary key,
Productname varchar (30),
Categories varchar (40),
price decimal (10,2)
);

Alter table products
add stockquantity int;

-- categories

create table Categories (
CategoryID int primary key,
CategoryName varchar (30)
);

-- sales

create table sales(
SaleID int primary key,
CustomerID int,
saleDate date ,
TotalAmount decimal (10,2),
foreign key (CustomerID) references customers(CustomerID)
);

alter table sales
modify saleDate date not null;

alter table sales
modify TotalAmount decimal (10,2) not null;
-- salesitems

create table saleitems (
saleitemsID int primary key,
saleID int,
productID int,
quantity int,
price decimal (10,2),
foreign key (saleID) references sales(SaleID),
foreign key (productID) references products(productID)
);

alter table saleitems
modify productID int not null,
modify quantity int not null;

-- discounts

create table discounts(
DiscountId int primary key,
productId int not null,
discountpercentage decimal (10,2) not null,
startDate date,
endDate date,
foreign key (productID) references products(productID)
);


-- inserting data in customers

insert into customers
(CustomerID,firstname,Lastname,Email,phone_number,Registration_date)
values
(1, 'Aarav', 'Sharma', 'aarav@gmail.com', '9876500001', '2025-01-10'),
(2, 'Priya', 'Patil', 'priya@gmail.com', '9876500002', '2025-02-15'),
(3, 'Rahul', 'Verma', 'rahul@gmail.com', '9876500003', '2025-03-20'),
(4, 'Sneha', 'Desai', 'sneha@gmail.com', '9876500004', '2025-04-05'),
(5, 'Rohan', 'Mehta', 'rohan@gmail.com', '9876500005', '2025-05-12'),
(6, 'Ananya', 'Joshi', 'ananya@gmail.com', '9876500006', '2025-06-18'),
(7, 'Karan', 'Shah', 'karan@gmail.com', '9876500007', '2025-07-22'),
(8, 'Neha', 'Kulkarni', 'neha@gmail.com', '9876500008', '2025-08-14'),
(9, 'Vikram', 'Singh', 'vikram@gmail.com', '9876500009', '2025-09-09'),
(10, 'Isha', 'Nair', 'isha@gmail.com', '9876500010', '2025-10-25'),
(11, 'Aditya', 'Rao', 'aditya@gmail.com', '9876500011', '2025-11-11'),
(12, 'Pooja', 'Gupta', 'pooja@gmail.com', '9876500012', '2025-12-19'),
(13, 'Sahil', 'Kadam', 'sahil@gmail.com', '9876500013', '2026-01-08'),
(14, 'Meera', 'Pawar', 'meera@gmail.com', '9876500014', '2026-01-20'),
(15, 'Arjun', 'Malhotra', 'arjun@gmail.com', '9876500015', '2026-02-14'),
(16, 'Kavya', 'Reddy', 'kavya@gmail.com', '9876500016', '2026-03-05'),
(17, 'Dev', 'Chopra', 'dev@gmail.com', '9876500017', '2026-04-12'),
(18, 'Riya', 'Saxena', 'riya@gmail.com', '9876500018', '2026-05-16'),
(19, 'Ishaan', 'Mishra', 'ishaan@gmail.com', '9876500019', '2026-06-21'),
(20, 'Tanvi', 'Deshmukh', 'tanvi@gmail.com', '9876500020', '2026-07-10');

select * from customers;

-- inserting data into products

INSERT INTO Products
(ProductID, Productname, Categories, price, stockquantity)
VALUES
(1, 'Rice', 'Food', 60.00, 100),
(2, 'Milk', 'Dairy', 30.00, 80),
(3, 'Bread', 'Bakery', 40.00, 50),
(4, 'Biscuits', 'Snacks', 25.00, 120),
(5, 'Shampoo', 'Personal Care', 180.00, 25),
(6, 'Soap', 'Personal Care', 45.00, 60),
(7, 'Orange Juice', 'Beverages', 90.00, 40),
(8, 'Cooking Oil', 'Cooking Oil', 150.00, 35),
(9, 'Apples', 'Fruits', 120.00, 45),
(10, 'Potatoes', 'Vegetables', 35.00, 90),
(11, 'Eggs', 'Food', 70.00, 55),
(12, 'Cheese', 'Dairy', 110.00, 30),
(13, 'Chocolate', 'Snacks', 50.00, 75),
(14, 'Detergent', 'Cleaning', 140.00, 20),
(15, 'Toothpaste', 'Personal Care', 85.00, 40),
(16, 'Coffee', 'Beverages', 200.00, 18),
(17, 'Cornflakes', 'Breakfast', 160.00, 28),
(18, 'Frozen Peas', 'Frozen Foods', 65.00, 32),
(19, 'Baby Lotion', 'Baby Care', 190.00, 15),
(20, 'Dog Food', 'Pet Supplies', 250.00, 12);

select * from products;

-- inserting data into categories

INSERT INTO Categories (CategoryID, CategoryName)
VALUES
(1, 'Food'),
(2, 'Beverages'),
(3, 'Dairy'),
(4, 'Personal Care'),
(5, 'Household'),
(6, 'Snacks'),
(7, 'Bakery'),
(8, 'Frozen Foods'),
(9, 'Fruits'),
(10, 'Vegetables'),
(11, 'Meat'),
(12, 'Seafood'),
(13, 'Breakfast'),
(14, 'Spices'),
(15, 'Cooking Oil'),
(16, 'Cleaning'),
(17, 'Stationery'),
(18, 'Pet Supplies'),
(19, 'Baby Care'),
(20, 'Health Products');

select * from categories;

-- inserting data into sales

INSERT INTO Sales (SaleID, CustomerID, SaleDate, TotalAmount)
VALUES
(1, 1, '2025-11-05', 120.00),
(2, 2, '2025-12-12', 180.00),
(3, 3, '2026-01-15', 75.00),
(4, 4, '2026-02-20', 360.00),
(5, 5, '2026-03-10', 200.00),
(6, 6, '2026-04-05', 150.00),
(7, 7, '2026-05-18', 240.00),
(8, 8, '2026-06-12', 100.00),
(9, 9, '2026-06-25', 270.00),
(10, 10, '2026-07-15', 320.00),
(11, 11, '2026-08-02', 90.00),
(12, 12, '2026-08-08', 300.00),
(13, 13, '2026-08-20', 125.00),
(14, 14, '2026-09-03', 450.00),
(15, 15, '2026-09-12', 220.00),
(16, 16, '2026-09-25', 400.00),
(17, 17, '2026-10-05', 160.00),
(18, 18, '2026-10-12', 195.00),
(19, 19, '2026-10-20', 350.00),
(20, 20, '2026-10-28', 500.00);

select * from sales;

-- inserting data insto salesitems

INSERT INTO SaleItems
(saleitemsID, saleID, productID, quantity, price)
VALUES
(1, 1, 1, 2, 60.00),
(2, 1, 4, 0, 25.00),
(3, 2, 5, 1, 180.00),
(4, 2, 6, 0, 45.00),
(5, 3, 3, 1, 40.00),
(6, 3, 4, 1, 25.00),
(7, 4, 5, 2, 180.00),
(8, 4, 6, 0, 45.00),
(9, 5, 7, 2, 90.00),
(10, 5, 4, 0, 25.00),
(11, 6, 8, 1, 150.00),
(12, 6, 10, 0, 35.00),
(13, 7, 9, 2, 120.00),
(14, 7, 10, 0, 35.00),
(15, 8, 11, 1, 70.00),
(16, 8, 2, 1, 30.00),
(17, 9, 12, 2, 110.00),
(18, 9, 13, 1, 50.00),
(19, 10, 14, 2, 140.00),
(20, 10, 15, 0, 85.00);

select * from saleitems;

-- isnering data into discounts

insert into discounts
(DiscountId, productID, discountpercentage, startDate, endDate)
values
(1, 1, 5.00, '2026-01-01', '2026-01-31'),
(2, 2, 10.00, '2026-02-01', '2026-02-28'),
(3, 3, 15.00, '2026-03-01', '2026-03-31'),
(4, 4, 10.00, '2026-04-01', '2026-04-30'),
(5, 5, 20.00, '2026-05-01', '2026-05-31'),
(6, 6, 5.00, '2026-06-01', '2026-06-30'),
(7, 7, 12.00, '2026-07-01', '2026-07-31'),
(8, 8, 8.00, '2026-08-01', '2026-08-31'),
(9, 9, 10.00, '2026-09-01', '2026-09-30'),
(10, 10, 15.00, '2026-10-01', '2026-10-31'),
(11, 11, 5.00, '2026-01-15', '2026-02-15'),
(12, 12, 10.00, '2026-02-15', '2026-03-15'),
(13, 13, 20.00, '2026-03-15', '2026-04-15'),
(14, 14, 12.00, '2026-04-15', '2026-05-15'),
(15, 15, 8.00, '2026-05-15', '2026-06-15'),
(16, 16, 15.00, '2026-06-15', '2026-07-15'),
(17, 17, 10.00, '2026-07-15', '2026-08-15'),
(18, 18, 5.00, '2026-08-15', '2026-09-15'),
(19, 19, 18.00, '2026-09-15', '2026-10-15'),
(20, 20, 10.00, '2026-10-15', '2026-11-15');

select * from discounts;

-- lets see total product in products
select count(*) as total_products from products;

-- same for salesitems
SELECT COUNT(*) AS Total_SaleItems FROM SaleItems;

-- now Finding products priced above ₹100
select productname,price from products where price> 100;

-- Find products belonging to the Food
select productname categories from products where categories = "food";

-- update price where productid is 1
UPDATE Products SET price = 65 WHERE ProductID = 1;

-- Display customers in alphabetical order by first name
SELECT CustomerID, FirstName, LastName FROM Customers
ORDER BY FirstName;

-- tell which product needs restocking
SELECT ProductID, Productname, stockquantity FROM Products
WHERE stockquantity < 20 ORDER BY stockquantity;

-- Display the unique product categories
select distinct categories from products;

-- Find products belonging to the Food or Dairy category
select productname,categories,price from products where categories="food" or categories="dairy";

-- Display categories named Food or Dairy
select * from categories where categoryname="food" or categoryname="dairy";

-- Find products priced above ₹100 with stock below 30
select productname,stockquantity,price from products where price > "100" and stockquantity <"30";

-- Find sales recorded between 1 August 2026 and 31 October 2026
select * from sales where saledate between "2026-08-01" and "2026-10=31";

-- Find discounts of 5%, 10%, or 15%
select * from discounts where discountpercentage in (5,10,15);

-- Calculate the total sales revenue recorded
select sum(totalamount) as total_revenue from sales;

-- Calculate the average discount percentage
select avg(discountpercentage) as avgerage_discount from discounts;

-- Find the largest quantity recorded in a single sale-item row
select max(quantity) as large_quantity from saleitems;

-- Find the minimum product price
select min(price) as min_price from products;

-- Count how many products belong to each category.
select categories, count(*) as total_products from products group by categories;

-- Find customers whose total recorded purchases exceed ₹300
select customerID, sum(totalamount) as total_spending from sales group by customerID having sum(totalamount)>300;

-- Display customer names alongside their bills
select c.firstname, c.lastname, s.saleID, s.saledate, s.totalamount 
from customers c inner join sales s on c.CustomerID=s.CustomerID;

-- Display products with their discount percentages.
select p.productID, p.productname, p.price, d.discountID, d.discountpercentage
from products p inner join discounts d on p.productID=d.productID;

-- identify its highest-spending customers.
SELECT c.CustomerID, c.firstname, c.Lastname, SUM(s.TotalAmount) AS TotalSpent
FROM Customers c INNER JOIN Sales s
    ON c.CustomerID = s.CustomerID
GROUP BY
    c.CustomerID, c.firstname, c.Lastname
ORDER BY TotalSpent DESC;

-- find customer who purchased products (left join)
select c.customerID, c.firstname, c.lastname, s.saleID, s.totalamount from customers c left join sales s 
on c.customerID=s.customerID;

-- display every sale, even if a matching customer record is missing(right join)
select c.customerID, c.firstname, c.lastname, s.saleID, s.totalamount from customers c right join sales s
on c.customerID=s.customerID;

-- give all possible sale even if sale or customer is missing(cross join)
SELECT c.CustomerID, c.firstname, s.SaleID, s.TotalAmount FROM Customers c LEFT JOIN Sales s
    ON c.CustomerID = s.CustomerID
UNION ALL
SELECT c.CustomerID, c.firstname, s.SaleID, s.TotalAmount FROM Customers c RIGHT JOIN Sales s
    ON c.CustomerID = s.CustomerID
WHERE c.CustomerID IS NULL;


-- give every possible combination of customers and products
SELECT c.firstname, p.Productname FROM Customers c CROSS JOIN Products p;
    
    
-- Find products priced above the average product price
select productname, price from products where price > (select avg(price) from products);

-- Find customers who have made at least one sale above ₹380
select customerID, firstname, lastname from customers 
where customerID in (select customerID from sales where totalamount > 380);

-- Classify products based on their stock levels (case)
select productname, stockquantity,
case
when stockquantity < 20 then "Low stock"
when stockquantity <= 50 then "moderate stock"
else "high stock" end as "stock_status"
from products;

-- Classify discounts based on their discount %
select productID, discountpercentage,
case
when discountpercentage <= 5 then "less discount"
when discountpercentage < 15 then "medium discount"
else "high discount" end as "discount_appiled"
from discounts;

-- to extract year and month from sales
select saleID,saledate,
year(saleDate) as saleyear, month(saleDate) as salemonth from sales;

-- sales made in 2025
select saleID,saleDate, totalamount from sales where year(saledate)="2026";

-- difference from the current date to sale date
select saleID,saledate,
datediff(curdate(), saledate) as daysincesales from sales;

-- convert to uppercase
select upper(firstname) as upperfirstname,
upper(lastname) as upperlastname from customers;

-- combine first and last name
select customerID,concat(firstname, ' ' , lastname) as fullname from customers; 

-- overall total sales
SELECT SaleID, CustomerID, TotalAmount,
    SUM(TotalAmount) OVER() AS OverallSales FROM Sales;

SELECT * FROM Categories;
SELECT ProductID, Productname, Categories
FROM Products;