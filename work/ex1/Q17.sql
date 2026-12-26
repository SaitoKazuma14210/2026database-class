SELECT
    category.name,
    ROUND(SUM(DATE(rental.return_date) - DATE(rental.rental_date)) / COUNT(rental.rental_id)::numeric, 2) AS average
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film_category ON inventory.film_id = film_category.film_id
JOIN category ON film_category.category_id = category.category_id
GROUP BY film_category.category_id, category.name
ORDER BY category.name;