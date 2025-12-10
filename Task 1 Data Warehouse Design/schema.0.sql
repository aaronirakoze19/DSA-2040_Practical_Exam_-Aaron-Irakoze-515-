PRAGMA foreign_keys = ON;

--CUSTOMER DIMENSION
CREATE TABLE IF NOT EXISTS CustomerDIM (
    CustomerKey   INTEGER PRIMARY KEY,  
    CustomerID    TEXT,
    CustomerName  TEXT,
    Location      TEXT
);

--PRODUCT DIMENSION
CREATE TABLE IF NOT EXISTS ProductDIM (
    ProductKey    INTEGER PRIMARY KEY,  
    ProductID     TEXT,
    ProductName   TEXT,
    Category      TEXT
);

--TIME DIMENSION
CREATE TABLE IF NOT EXISTS TimeDIM (
    TimeKey   INTEGER PRIMARY KEY,     
    Date      TEXT,                     
    Quarter   INTEGER,
    Year      INTEGER
);


--FACT TABLE

CREATE TABLE IF NOT EXISTS SalesFact (
    SalesKey     INTEGER PRIMARY KEY,
    CustomerKey  INTEGER,
    ProductKey   INTEGER,
    TimeKey      INTEGER,
    Quantity     INTEGER,
    SalesAmount  REAL,

    FOREIGN KEY (CustomerKey) REFERENCES CustomerDIM(CustomerKey),
    FOREIGN KEY (ProductKey)  REFERENCES ProductDIM(ProductKey),
    FOREIGN KEY (TimeKey)     REFERENCES TimeDIM(TimeKey)
);


Why Schema?
I used a star (schema) because it provides a simpler layout where the fact
table connects directly to each dimension, making analysis faster and easier.
It also improves query performance since fewer joins are required compared to a snowflake schema. 
Snowflake schemas add extra normalization, which wasn’t necessary for this retail dataset and
would only slow down reporting.