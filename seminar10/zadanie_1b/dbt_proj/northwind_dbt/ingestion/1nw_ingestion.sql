-- CREATE DATABASE northwind_dbt;

CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.categories, bronze.customers, bronze.employees,
                     bronze.shippers, bronze.suppliers, bronze.products,
                     bronze.orders, bronze.orderdetails;

CREATE TABLE bronze.categories (
    categoryid   TEXT,
    categoryname TEXT,
    description  TEXT,
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.customers (
    customerid   TEXT,
    customername TEXT,
    contactname  TEXT,
    address      TEXT,
    city         TEXT,
    postalcode   TEXT,
    country      TEXT,
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.employees (
    employeeid   TEXT,
    lastname     TEXT,
    firstname    TEXT,
    birthdate    TEXT,
    photo        TEXT,
    notes        TEXT,
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.shippers (
    shipperid    TEXT,
    shippername  TEXT,
    phone        TEXT,
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.suppliers (
    supplierid   TEXT,
    suppliername TEXT,
    contactname  TEXT,
    address      TEXT,
    city         TEXT,
    postalcode   TEXT,
    country      TEXT,
    phone        TEXT,
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.products (
    productid    TEXT,
    productname  TEXT,
    supplierid   TEXT,
    categoryid   TEXT,
    unit         TEXT,
    price        TEXT,
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.orders (
    orderid      TEXT,
    customerid   TEXT,
    employeeid   TEXT,
    orderdate    TEXT,
    shipperid    TEXT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at   TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE bronze.orderdetails (
    orderdetailid TEXT,
    orderid       TEXT,
    productid     TEXT,
    quantity      TEXT,
    _source_file  TEXT DEFAULT 'orderdetails.csv',
    _loaded_at    TIMESTAMPTZ DEFAULT now()
);

\copy bronze.categories   (categoryid, categoryname, description)                                   FROM './data/categories.csv'   WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.customers    (customerid, customername, contactname, address, city, postalcode, country) FROM './data/customers.csv'    WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.employees    (employeeid, lastname, firstname, birthdate, photo, notes)                 FROM './data/employees.csv'    WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.shippers     (shipperid, shippername, phone)                                            FROM './data/shippers.csv'     WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.suppliers    (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM './data/suppliers.csv' WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.products     (productid, productname, supplierid, categoryid, unit, price)              FROM './data/products.csv'     WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.orders       (orderid, customerid, employeeid, orderdate, shipperid)                    FROM './data/orders.csv'       WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');
\copy bronze.orderdetails (orderdetailid, orderid, productid, quantity)                              FROM './data/orderdetails.csv' WITH (FORMAT csv, DELIMITER ';', HEADER true, ENCODING 'UTF8');