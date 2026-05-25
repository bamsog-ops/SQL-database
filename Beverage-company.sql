-- creating the database
create database BeverageCompany1;
-- opening the new database created
use BeverageCompany1;
-- creating tables
-- table for the company
create table company1 (
companyCode int primary key,
companyName varchar(28) not null,
companylocation varchar(28),
);
--table for the products
create table products1 (
productID int primary key,
productType varchar(28),
productQuantity int,
proproductPrice int,
);
-- table for the employees
create table employee1 (
emplID varchar(28) primary key,
emplFirstName varchar(28) not null,
emplMiddleName varchar(28) not null,
emplLastName varchar(28) not null,
emplPhone varchar(28),
emplSalary int,
emplAccount varchar(28)
);
-- table for the dependents
create table dependents1 (
emplID varchar(28),
DependentName varchar(28) not null,
dependentAge int,
dependentGender varchar(4),
foreign key (emplID) references employee1(emplID)
);
-- table for the customers
create table customer1 (
customerID int primary key,
customerName varchar(28) not null,
customerAccount varchar(28) not null UNIQUE,
);-- table for the suppliers
create table supplier1 (
supplierID varchar(15) primary key,
supplierName varchar(28) not null,
tradeLicense varchar(28) not null,
itemType varchar(28),
itemQuantity int,
itemPrice int,
);
-- Create Orders table
CREATE TABLE orders1 (
orderID INT PRIMARY KEY,
customerID int NOT NULL,
productID int NOT NULL,
order_date DATE NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
FOREIGN KEY (customerID) REFERENCES customer1(customerID),
FOREIGN KEY (productID) REFERENCES products1(productID)
);
-- Create Supply table (relationship between Supplier and Company)
CREATE TABLE supply1 (
supplyID INT PRIMARY KEY,
supplierID varchar(15) NOT NULL,
companyCode int NOT NULL,
supply_date DATE NOT NULL,
quantity INT NOT NULL CHECK (quantity > 0),
FOREIGN KEY (supplierID) REFERENCES supplier1(supplierID),
FOREIGN KEY (companyCode) REFERENCES company1(companyCode)
);
--The mapping diagram taken from the Database system
current_quantity
productQuantity
supply1
supplyID
supplierID
orders1
company1
orderID
emplID
emplFirstName
productIDcustomerNameemplMiddleName
order_datecustomerAccountemplLastName
customerID
companyCodecompanyNamesupply_datecompanylocation
quantity
employee1
customer1
customerIDcompanyCode
quantity
emplPhone
emplSalary
emplAccount
supplier1products1
supplierIDproductID
supplierNameproductType
tradeLicenseproductQuantity
itemTypeproproductPrice
itemQuantity
itemPrice
use BeverageCompany1;
-- populating the tables
insert into company1 (companyCode, companyName, companylocation) values
dependents1
emplID
DependentName
dependentAge
dependentGender(14352, 'Moha PLC', 'Ethiopia, Addis Ababa'),
(13654, 'Gold Inc', 'Ethiopia, Adama');
-- Insert sample data into products
insert into products1 (productID, productType, productQuantity, proproductPrice) values
(356233,'Coca Cola', 5543, 100),
(547354,'Sprite', 6345, 50),
(645624,'Mirinda', 6354, 10),
(678456,'Fanta', 5463, 20);
-- Insert sample data into Employee
INSERT INTO employee1 (emplID, emplFirstName, emplMiddleName, emplLastName, emplPhone,
emplSalary, emplAccount) VALUES
('EMP001', 'Ayelech', 'Firew', 'Tolosa', '0911123456', 25000, '100023456789'),
('EMP002', 'Bekele', 'Abebe', 'Chala', '0911123457', 18000, '100023456788'),
('EMP003', 'Kebede', 'Zinaw', 'Gemechu', '0911123458', 15000, '100023456787')
-- Insert sample data into Dependent
INSERT INTO dependents1 (emplID, DependentName, dependentAge, dependentGender) VALUES
('EMP001', 'yonas fanta', 12, 'M'),
('EMP001', 'Girum Bekele', 10, 'M'),
('EMP002', 'Alem Mulatu', 5, 'F');
-- Insert sample data into Customer
INSERT INTO customer1 (customerID, customerName, customerAccount) VALUES
(3563455, 'Supermarket Chain', '200034567890'),
(6734523, 'Hotel Plaza', '200034567891'),
(3464752, 'Restaurant Group', '200034567892');
-- Insert sample data into Supplier
INSERT INTO supplier1 (supplierID, supplierName, tradeLicense, itemType, itemQuantity,
itemPrice) VALUES
('SUPP001', 'Sugar Distributors', 'TL1001', 'Sugar', 3452, 50),
('SUPP002', 'Gold Inc.', 'TL1002', 'Flavorings',4522, 120),
('SUPP003', 'Bottle Makers', 'TL1003', 'Bottles', 4523, 50)
-- Insert sample data into Orders
INSERT INTO orders1 (orderID, customerID, productID, order_date, quantity) VALUES
(65764, 3563455, 356233, '2025-04-01', 100),
(34563, 6734523, 547354, '2025-04-01', 80),
(34566, 3464752, 678456, '2025-04-02', 50);
-- Insert sample data into Supply
INSERT INTO supply1 VALUES
(356245, 'SUPP001', 14352, '2025-03-30', 1000),
(624563, 'SUPP003', 14352, '2025-03-31', 2000);
select * from company1;
select * from products1;
select * from employee1;
select * from customer1;
select * from orders1;
select * from supplier1;
select * from supply1;
-- 7.1 WHERE clause example
select * from products1 where proproductPrice > 22;
-- 7.2 GROUP BY exampleselect productID, SUM(quantity) as total_ordered
from orders1 group by productID;
-- 7.3 TOP CLAUSE equivalent
SELECT * FROM employee1 ORDER BY emplSalary;
-- 7.4 Update example
update products1 set proproductPrice = 24 where productID = 547354;
select * from dependents1;
-- 7.5 Delete example
delete from dependents1 where dependentAge < 10;
-- 8.1 Subquery example
select emplID, emplFirstName, emplLastName from employee1
where emplSalary > (select AVG(emplSalary) from employee1);
-- 8.2 JOIN example
select * from orders1 inner
JOIN customer1 ON customer1.customerID = orders1.customerID
JOIN products1 ON products1.productID = orders1.productID;
-- 8.3 Aggregate function in WHERE clause
select productType, productQuantity from products1
where productQuantity > (select AVG(productQuantity) from products1);
-- 9.1 View from single table
create view HighSalaryEmployees as
select emplID, emplFirstName, emplLastName, emplSalary from employee1
WHERE emplSalary > 18000;
-- 9.2 View from two tables
create view ProductOrders as
select p.productType, p.proproductPrice, COUNT(o.orderID) as order_count from products1 p
LEFT JOIN orders1 o on p.productID = o.productID
group by p.productID, p.productType, p.proproductPrice;
-- 9.3 Stored procedure from single table
create procedure GetEmployeeDependents @p_emplID varchar(10)
as
BEGIN
select d.DependentName, d.dependentAge, d.dependentGender
from dependents1 d
where d.emplID = p_emplID;
END
-- 9.4 Stored procedure from two tables
CREATE PROCEDURE GetCustomerOrders
@cust_id VARCHAR(15)
as
BEGIN
select o.orderID, p.productType, o.quantity, o.order_date, (o.quantity *
p.proproductPrice) as total_amount
from orders1 o
JOIN products1 p ON o.productID = p.productID
WHERE o.customerID = @cust_id;
END
-- 10.1 Create users
create login manager with password='12345678';create login employee with password = '12345678';
use BeverageCompany1;
create user manager for login manager;
create user employee for login employee;
-- 10.2 Grant privileges at table level
GRANT select, insert, update on dbo.supplier1 to manager;
GRANT select on dbo.customer1 to employee;
GRANT select on dbo.employee1 to employee;
-- 10.3 Grant record level permissions (using views)
GRANT select on dbo.HighSalaryEmployees to manager;
-- 10.4 Revoke privileges
REVOKE update on dbo.employee1 from manager;
-- 11. Transaction example demonstrating atomicity and consistency
BEGIN transaction;
-- Try to update two tables as part of one transaction
update products1 set productQuantity = productQuantity-100
where productID= 547354;
insert into orders1 values (141234, 3464752, 678456, GETDATE(), 100);
-- Check if the product has enough quantity
DECLARE @current_quantity int;
select productQuantity into current_quantity from products1 where productID = 547354;
IF @current_quantity < 0
begin
ROLLBACK;
SELECT 'Transaction rolled back - not enough quantity';
end
ELSE
begin
COMMIT;
SELECT 'Transaction committed successfully';
END
