-- View fact and dimension data.

SELECT * FROM movie_rental_dw.dim_date ORDER BY date_key;
SELECT * FROM movie_rental_dw.dim_film ORDER BY film_key;
SELECT * FROM movie_rental_dw.dim_customer ORDER BY customer_key;
SELECT * FROM movie_rental_dw.dim_store ORDER BY store_key;
SELECT * FROM movie_rental_dw.fact_rental ORDER BY rental_fact_key;
SELECT * FROM movie_rental_dw.fact_payment ORDER BY payment_fact_key;
