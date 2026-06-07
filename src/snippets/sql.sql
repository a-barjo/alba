WITH ranked AS (
   SELECT name, salary,
          ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) AS rn
   FROM employees
)
SELECT name, salary,
       JSON_OBJECT('rank' VALUE rn) AS meta
FROM ranked
WHERE rn <= 3;
