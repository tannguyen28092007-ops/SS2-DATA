CREATE TABLE customers (
    customerid INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age > 0)
);

CREATE TABLE orders (
    orderid INT PRIMARY KEY AUTO_INCREMENT,
    orderdate DATETIME DEFAULT CURRENT_TIMESTAMP,
    totalamount DECIMAL(19, 4) NOT NULL CHECK (totalamount >= 0),
    customerid INT NOT NULL,
    CONSTRAINT fk_customerorder 
    FOREIGN KEY (customerid) REFERENCES customers(customerid)
    ON DELETE CASCADE
);