--The case of ITC and ITS sales
Create a excel datasheet containing the COLumn name, distribution id,name, city, region, phone number.
--TABLE OF DISTRIBUTORS--demo
CREATE TABLE distributors (
  distributor_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  city TEXT,
  region TEXT,
  phone TEXT
  );
  
  --Dropping the table--
  drop table distributors;
  
  --Create a table with the name products containing product id, brand, category, price and stock--distributors
  create table product(
    product_id integer PRIMARY key,
    product_name TEXT NOT NULL UNIQUE,
    brand TEXT,
    category TEXT not NULL,
    price REAL CHECK (price>0),
    stock INTEGER DEFAULT 0
    );
    
    --Create a table containing name sales and should have sales id, product id, distributor id, sales date, quantity,and amount--distributors
  create table sales(
    sales_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    distributor_id INTEGER,
    sales_date TEXT,
    quantity INTEGER CHECK (quantity>0),
    amount REAL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN key (distributor_id) REFERENCES distributors(distributor_id)
    );
    
    --Checking the column--
    PRAGMA table_info(sales);
    PRAGMA table_info(products);
    PRAGMA table_info(distributors);
    
    