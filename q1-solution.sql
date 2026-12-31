-- 1. DDL: Create a temporary table for the new customer
CREATE TEMP TABLE new_customer (
   customer_id SERIAL PRIMARY KEY,
   store_id SMALLINT NOT NULL DEFAULT 1,
   first_name VARCHAR(45) NOT NULL,
   last_name VARCHAR(45) NOT NULL,
   email VARCHAR(50),
   address_id SMALLINT NOT NULL,
   activebool BOOLEAN NOT NULL DEFAULT TRUE,
   create_date DATE NOT NULL DEFAULT CURRENT_DATE,
   active INT DEFAULT 1
);

-- 2. DML: Insert a record for the new customer
INSERT INTO new_customer (
   store_id,
   first_name,
   last_name,
   email,
   address_id,
   activebool,
   active
)
VALUES (
   1,
   'Maya',
   'Tesfaye',
   'maya.tesfaye@example.com',
   605,
   TRUE,
   1
);

-- Verify the inserted row
SELECT * FROM new_customer;
