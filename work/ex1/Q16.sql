SELECT
    category.name,
    COUNT(rental.rental_id),
    SUM(payment.amount) AS amount
FROM rental
JOIN inventory ON rental.inventory_id = inventory.inventory_id
JOIN film_category ON inventory.film_id = film_category.film_id
JOIN category ON film_category.category_id = category.category_id
JOIN payment ON rental.rental_id = payment.rental_id
GROUP BY film_category.category_id, category.name
ORDER BY category.name;