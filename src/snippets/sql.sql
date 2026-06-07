-- fetch user orders
SELECT
  u.id,
  u.name,
  o.total AS order_total
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.total > 100
ORDER BY o.total DESC;
