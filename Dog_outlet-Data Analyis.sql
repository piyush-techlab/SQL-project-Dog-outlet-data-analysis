create database if not exists Dog_outlet_Analysis

use Dog_outlet_Analysis;

CREATE TABLE products (
    ProductID INT,
    ProductName VARCHAR(300),
    `Description` VARCHAR(1000),
    Price DECIMAL(10,2),
    Category VARCHAR(150),
    Brand VARCHAR(150),
    Weight VARCHAR(50),
    Flavor VARCHAR(100),
    Grain VARCHAR(100),
    Material VARCHAR(100),
    Color VARCHAR(100),
    SubCategory VARCHAR(150)
)
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;


LOAD DATA LOCAL INFILE '/tmp/SQL DATASETS/PREMIUM Dog Outlet/archive (3)/product - product.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
 ProductID,
 ProductName,
 Description,
 Price,
 Category,
 Brand,
 Weight,
 Flavor,
 Grain,
 Material,
 Color,
 SubCategory
);

select * from customer
select * from branch
select * from employee
select * from products
select * from transactionitems
select * from transactions

-- Product category wise total Sales (Products table and TransactionItmes Table - Pivot ProductID)

select T1.Category,round (sum(T1.SaleTotal),0) from (select products.ProductID, products.ProductName,products.Category, transactionitems.SaleTotal from  products join transactionitems on products.ProductID=transactionitems.ProductID) as T1 group by Category

-- Top 3 product sales 

select products.ProductID, products.ProductName,products.Category, transactionitems.SaleTotal from  products join transactionitems on products.ProductID=transactionitems.ProductID order by transactionitems.SaleTotal desc limit 3

-- state branch wise employee count ( Branch & Employeee table join)

select Employee_branch_report.state, count(Employee_branch_report.EmployeeName) from (select branch.BranchID, branch.State, branch.country,employee.EmployeeName from branch join employee on branch.BranchID= employee.BranchID) as Employee_branch_report group by Employee_branch_report.state
