USE ELEVATE ;
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName TEXT NOT NULL,
    City TEXT
);

CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    OrderDate TEXT,
    Amount REAL,
    CustomerID INTEGER,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
(1, 'Amit', 'Pune'),
(2, 'Sneha', 'Mumbai'),
(3, 'Rahul', 'Delhi'),
(4, 'Priya', 'Chennai');

INSERT INTO Orders (OrderID, OrderDate, Amount, CustomerID)
VALUES
(101, '2024-06-01', 1200, 1),
(102, '2024-06-05', 2500, 2),
(103, '2024-06-10', 1800, 1),
(104, '2024-06-12', 3000, 3);

SELECT Customers.CustomerID, CustomerName, City, OrderID, Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.CustomerID, CustomerName, City, OrderID, Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.CustomerID, CustomerName, City, OrderID, Amount
FROM Orders
LEFT JOIN Customers
ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.CustomerID, CustomerName, City, OrderID, Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT Customers.CustomerID, CustomerName, City, OrderID, Amount
FROM Orders
LEFT JOIN Customers
ON Customers.CustomerID = Orders.CustomerID;

SELECT CustomerName, OrderID
FROM Customers
CROSS JOIN Orders;
