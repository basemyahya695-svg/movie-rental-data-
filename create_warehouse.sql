-- Create tables in a fresh warehouse, then load data with load_warehouse.ipynb.
CREATE DATABASE IF NOT EXISTS movie_rental_dw
    CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE movie_rental_dw;

CREATE TABLE dim_date (
    date_key INT UNSIGNED NOT NULL,
    full_date DATE NULL,
    day_of_month TINYINT UNSIGNED NULL,
    month_number TINYINT UNSIGNED NULL,
    month_name VARCHAR(9) NULL,
    quarter_number TINYINT UNSIGNED NULL,
    year_number SMALLINT UNSIGNED NULL,
    PRIMARY KEY (date_key),
    UNIQUE KEY uq_date_full_date (full_date)
) ENGINE=InnoDB;

CREATE TABLE dim_film (
    film_key INT UNSIGNED NOT NULL AUTO_INCREMENT,
    source_film_id SMALLINT UNSIGNED NULL,
    title VARCHAR(128) NOT NULL,
    release_year SMALLINT UNSIGNED NULL,
    rating VARCHAR(5) NULL,
    length_minutes SMALLINT UNSIGNED NULL,
    rental_rate DECIMAL(4,2) NULL,
    PRIMARY KEY (film_key),
    UNIQUE KEY uq_film_source (source_film_id)
) ENGINE=InnoDB;

CREATE TABLE dim_customer (
    customer_key INT UNSIGNED NOT NULL AUTO_INCREMENT,
    source_customer_id SMALLINT UNSIGNED NULL,
    full_name VARCHAR(91) NOT NULL,
    active TINYINT UNSIGNED NULL,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    PRIMARY KEY (customer_key),
    UNIQUE KEY uq_customer_source (source_customer_id)
) ENGINE=InnoDB;

CREATE TABLE dim_store (
    store_key INT UNSIGNED NOT NULL AUTO_INCREMENT,
    source_store_id TINYINT UNSIGNED NULL,
    address VARCHAR(50) NOT NULL,
    district VARCHAR(20) NOT NULL,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    PRIMARY KEY (store_key),
    UNIQUE KEY uq_store_source (source_store_id)
) ENGINE=InnoDB;

CREATE TABLE fact_rental (
    rental_fact_key BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    source_rental_id INT NOT NULL,
    rental_date_key INT UNSIGNED NOT NULL,
    film_key INT UNSIGNED NOT NULL,
    customer_key INT UNSIGNED NOT NULL,
    store_key INT UNSIGNED NOT NULL,
    rental_count TINYINT UNSIGNED NOT NULL DEFAULT 1,
    PRIMARY KEY (rental_fact_key),
    UNIQUE KEY uq_rental_source (source_rental_id),
    CONSTRAINT fk_rental_date FOREIGN KEY (rental_date_key) REFERENCES dim_date(date_key),
    CONSTRAINT fk_rental_film FOREIGN KEY (film_key) REFERENCES dim_film(film_key),
    CONSTRAINT fk_rental_customer FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
    CONSTRAINT fk_rental_store FOREIGN KEY (store_key) REFERENCES dim_store(store_key)
) ENGINE=InnoDB;

CREATE TABLE fact_payment (
    payment_fact_key BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    source_payment_id SMALLINT UNSIGNED NOT NULL,
    source_rental_id INT NULL,
    payment_date_key INT UNSIGNED NOT NULL,
    film_key INT UNSIGNED NOT NULL,
    customer_key INT UNSIGNED NOT NULL,
    store_key INT UNSIGNED NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_count TINYINT UNSIGNED NOT NULL DEFAULT 1,
    PRIMARY KEY (payment_fact_key),
    UNIQUE KEY uq_payment_source (source_payment_id),
    CONSTRAINT fk_payment_date FOREIGN KEY (payment_date_key) REFERENCES dim_date(date_key),
    CONSTRAINT fk_payment_film FOREIGN KEY (film_key) REFERENCES dim_film(film_key),
    CONSTRAINT fk_payment_customer FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
    CONSTRAINT fk_payment_store FOREIGN KEY (store_key) REFERENCES dim_store(store_key)
) ENGINE=InnoDB;

INSERT INTO dim_date (date_key) VALUES (0);
INSERT INTO dim_film (film_key, source_film_id, title)
VALUES (1, NULL, 'Unknown');
INSERT INTO dim_customer (customer_key, source_customer_id, full_name, city, country)
VALUES (1, NULL, 'Unknown', 'Unknown', 'Unknown');
INSERT INTO dim_store (store_key, source_store_id, address, district, city, country)
VALUES (1, NULL, 'Unknown', 'Unknown', 'Unknown', 'Unknown');
