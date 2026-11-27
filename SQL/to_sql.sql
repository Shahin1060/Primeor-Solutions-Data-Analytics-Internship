CREATE DATABASE internship;
USE internship;

CREATE TABLE dataset (
    Order_id        VARCHAR(30),
    Order_date      DATE,
    Ship_date       DATE,
    Ship_Mode       VARCHAR(30),
    Customer_Name   VARCHAR(100),
    Segment         VARCHAR(30),
    State           VARCHAR(100),
    Country         VARCHAR(100),
    Market          VARCHAR(30),
    Region          VARCHAR(30),
    Product_Id      VARCHAR(30),
    Category        VARCHAR(50),
    Sub_Category    VARCHAR(50),
    Product_name    VARCHAR(255),
    Sales           DECIMAL(12,2),
    Quantity        INT,
    Discount        DECIMAL(5,3),
    Profit          DECIMAL(12,4),
    Shipping_Cost   DECIMAL(12,2),
    Order_Priority  VARCHAR(20),
    Year            INT
);
SET GLOBAL local_infile = 1;


-- LOAD DATA LOCAL INFILE 'C:/Users/lenovo/OneDrive/Desktop/internship/Cleaned_Dataset.csv'
-- INTO TABLE dataset
-- FIELDS TERMINATED BY ',' ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n'
-- IGNORE 1 ROWS
-- (Order_id, @od, @sd, Ship_Mode, Customer_Name, Segment, State, Country, Market, Region,
--  Product_Id, Category, Sub_Category, Product_name, Sales, Quantity, Discount, Profit,
--  Shipping_Cost, Order_Priority, Year)
-- SET Order_date = COALESCE(STR_TO_DATE(@od,'%m/%d/%Y'), STR_TO_DATE(@od,'%d-%m-%Y'), STR_TO_DATE(@od,'%Y-%m-%d')),
--     Ship_date  = COALESCE(STR_TO_DATE(@sd,'%m/%d/%Y'), STR_TO_DATE(@sd,'%d-%m-%Y'), STR_TO_DATE(@sd,'%Y-%m-%d'));
--     
SELECT COUNT(*) FROM dataset;

describe dataset;

select* from dataset
limit 5;
