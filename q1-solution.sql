
   last_name VARCHAR(45) NOT NULL,
   email VARCHAR(50),
   address_id SMALLINT NOT NULL,
   activebool BOOLEAN NOT NULL DEFAULT cd ~/ldya/sql-project-batch18-19
URL=$(printf 'https://%s/%s/%s.git' 'github.com' 'lidya-habtegiorgis' 'sql-project-batch18-19')
git remote set-url origin "$URL"
git pull origin maincd ~/ldya/sql-project-batch18-19
URL=$(printf 'https://%s/%s/%s.git' 'github.com' 'lidya-habtegiorgis' 'sql-project-batch18-19')
git remote set-url origin "$URL"
gcd ~/ldya/sql-project-batch18-19
URL=$(printf 'https://%s/%s/%s.git' 'github.com' 'lidya-habtegiorgis' 'sql-project-batch18-19')
git remote set-url origin "$URL"
git pull origin mainit pull origin main

cd ~/ldya/sql-project-batch18-19
URL=$(printf 'https://%s/%s/%s.git' 'github.com' 'lidya-habtegiorgis' 'sql-project-batch18-19')
-- Scenario 1: New customer, rental, and payment
CREATE TEMP TABLE new_customer (
   customer_id SERIAL PRIMARY KEY,
   store_id SMALLINT NOT NULL DEFAULT 1,
   first_name VARCHAR(45) NOT NULL,
TRUE,
   create_date DATE NOT NULL DEFAULT CURRENT_DATE,
   active INT DEFAULT 1
);

INSERT INTO new_customer (
   store_id, first_name, last_name, email, address_id, activebool, active
)
VALUES (
   1, 'Maya', 'Tesfaye', 'maya.tesfaye@example.com', 605, TRUE, 1
);

WITH inserted_customer AS (
   INSERT INTO customer (
       store_id, first_name, last_name, email, address_id, activebool, create_date, active
   )
   SELECT
       store_id, first_name, last_name, email, address_id, activebool, create_date, active
   FROM new_customer
   RETURNING customer_id
),
inserted_rental AS (
   INSERT INTO rental (rental_date, inventory_id, customer_id, staff_id)
   SELECT CURRENT_TIMESTAMP, 1, customer_id, 1
   FROM inserted_customer
   RETURNING rental_id, customer_id, staff_id
)
INSERT INTO payment (customer_id, staff_id, rental_id, amount, payment_date)
SELECT customer_id, staff_id, rental_id, 4.99, CURRENT_TIMESTAMP
FROM inserted_rental;

-- Scenario 2: New film and 3 available inventory copies
CREATE TEMP TABLE new_film (
   title VARCHAR(255) NOT NULL,
   description TEXT,
   release_year INT,
   language_id SMALLINT NOT NULL,
   rental_duration SMALLINT NOT NULL DEFAULT 3,
   rental_rate NUMERIC(4, 2) NOT NULL DEFAULT 4.99,
   length SMALLINT,
   replacement_cost NUMERIC(5, 2) NOT NULL DEFAULT 19.99,
   rating mpaa_rating DEFAULT 'PG'
);

INSERT INTO new_film (
   title, description, release_year, language_id, rental_duration, rental_rate, length, replacement_cost, rating
)
VALUES (
   'Midnight in Addis',
   'A jazz musician searches the city for a lost vinyl recording before dawn.',
   2026,
   1,
   5,
   3.99,
   112,
   21.99,
   'PG-13'
);

WITH inserted_film AS (
   INSERT INTO film (
       title, description, release_year, language_id, rental_duration, rental_rate, length, replacement_cost, rating
   )
   SELECT
       title, description, release_year, language_id, rental_duration, rental_rate, length, replacement_cost, rating
   FROM new_film
   RETURNING film_id
)
INSERT INTO inventory (film_id, store_id)
SELECT film_id, 1
FROM inserted_film
CROSS JOIN generate_series(1, 3);