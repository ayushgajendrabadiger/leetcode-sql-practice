(SELECT u.name AS results
FROM MovieRating m1
JOIN Users u
ON u.user_id = m1.user_id
GROUP BY u.user_id, u.name
ORDER BY COUNT(*) DESC, u.name ASC
LIMIT 1)

UNION ALL

(SELECT m.title AS results
FROM MovieRating m1
JOIN Movies m
ON m.movie_id = m1.movie_id
WHERE m1.created_at >= '2020-02-01'
AND m1.created_at < '2020-03-01'
GROUP BY m.movie_id, m.title
ORDER BY AVG(m1.rating) DESC, m.title ASC
LIMIT 1);
