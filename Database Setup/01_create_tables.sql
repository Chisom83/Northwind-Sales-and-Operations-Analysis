--Creating the Customer Table
CREATE TABLE Customer(
	Customer_Id CHAR(5) PRIMARY KEY,
	Company_Name VARCHAR(37),
	Contact_Name VARCHAR(24),
	Contact_Title VARCHAR(31),
	City VARCHAR(16),
	Country VARCHAR(12)
);

--Creating the Categories table
CREATE TABLE Categories(
	Category_Id INTEGER PRIMARY KEY,
	Category_Name VARCHAR(17),
	Description VARCHAR(60)
);

--Creating the Employees table
CREATE TABLE Employee(
	Employee_Id INTEGER PRIMARY KEY,
	Employee_Name VARCHAR(17),
	Title VARCHAR(20),
	City VARCHAR(8),
	Country VARCHAR(3),
	ReportsTo INTEGER
);

--Creating the Shipper table
CREATE TABLE Shipper(
	Shipper_Id INTEGER PRIMARY KEY,
	Company_Name VARCHAR(16)
);

--Creating the Product table
CREATE TABLE Product(
	Product_Id INTEGER PRIMARY KEY,
	Product_Name VARCHAR(35),
	Quantity_PerUnit VARCHAR(20),
	Unit_Price NUMERIC(10,2),
	Discontinued BOOLEAN,
	Category_Id INTEGER REFERENCES Categories(Category_Id)
);

--Creating the Orders table
CREATE TABLE Orders(
	Order_Id INTEGER PRIMARY KEY,
	Customer_Id CHAR(5) REFERENCES Customer(Customer_Id),  
	Employee_Id INTEGER REFERENCES Employee(Employee_Id),
	Order_Date DATE,
	Required_Date DATE,
	Shipped_Date DATE,
	Shipper_Id  INTEGER REFERENCES Shipper(Shipper_Id),
	Freight NUMERIC(10,2)
);

--Creating the Order Detail Table
CREATE TABLE Order_Detail(
	Order_id INTEGER REFERENCES Orders(Order_Id), 
	Product_Id INTEGER REFERENCES Product(Product_Id),
	Quantity INTEGER,
    	Discount FLOAT
);

-- View tables
SELECT *
FROM categories;