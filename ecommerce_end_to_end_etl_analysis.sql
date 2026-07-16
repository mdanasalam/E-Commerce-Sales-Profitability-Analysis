USE Ecommerce_Analysis;
DROP TABLE IF EXISTS Sales_Orders;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;


CREATE TABLE Customers (
    Customer_ID VARCHAR(50) PRIMARY KEY,
    Customer_Age INT,
    Customer_Gender VARCHAR(20),
    Country VARCHAR(50),
    City VARCHAR(50),
    Membership_Status VARCHAR(50),
    Customer_Lifetime_Value DECIMAL(12,2)
);

INSERT INTO Customers
SELECT Customer_ID, Customer_Age, Customer_Gender, Country, City, Membership_Status, Customer_Lifetime_Value
FROM (
    SELECT 
        Customer_ID, Customer_Age, Customer_Gender, Country, City, Membership_Status, Customer_Lifetime_Value,
        ROW_NUMBER() OVER (PARTITION BY Customer_ID ORDER BY Customer_Lifetime_Value DESC) as row_num
    FROM raw_ecommerce_data
) as ranked_data
WHERE row_num = 1;



CREATE TABLE Products (
    Product_ID VARCHAR(50) PRIMARY KEY,
    Product_Category VARCHAR(50),
    Product_Subcategory VARCHAR(50),
    Brand VARCHAR(50),
    Unit_Price DECIMAL(10,2)
);

INSERT IGNORE INTO Products
SELECT Product_ID, Product_Category, Product_Subcategory, Brand, Unit_Price
FROM (
    SELECT 
        Product_ID, Product_Category, Product_Subcategory, Brand, Unit_Price,
        ROW_NUMBER() OVER (PARTITION BY Product_ID ORDER BY Unit_Price DESC) as row_num
    FROM raw_ecommerce_data
) as ranked_products
WHERE row_num = 1;


CREATE TABLE Sales_Orders (
    Order_ID VARCHAR(50),
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Order_Date DATE,
    Quantity INT,
    Discount_Percent DECIMAL(5,2),
    Discount_Amount DECIMAL(10,2),
    Tax_Amount DECIMAL(10,2),
    Shipping_Cost DECIMAL(10,2),
    Order_Amount DECIMAL(10,2),
    Profit_Amount DECIMAL(10,2),
    Profit_Margin_Percent DECIMAL(5,2),
    Payment_Method VARCHAR(50),
    Device_Type VARCHAR(50),
    Traffic_Source VARCHAR(50),
    Order_Status VARCHAR(50),
    Returned VARCHAR(10),
    Review_Rating DECIMAL(3,1),
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- Ab hum data load karenge. Agar kisi product_id ka link primary table se miss ho raha hoga, toh IGNORE use skip nahi hone dega.
INSERT IGNORE INTO Sales_Orders 
SELECT 
    Order_ID, Customer_ID, Product_ID, Order_Date, Quantity, 
    Discount_Percent, Discount_Amount, Tax_Amount, Shipping_Cost, 
    Order_Amount, Profit_Amount, Profit_Margin_Percent, Payment_Method, 
    Device_Type, Traffic_Source, Order_Status, Returned, Review_Rating
FROM raw_ecommerce_data;
