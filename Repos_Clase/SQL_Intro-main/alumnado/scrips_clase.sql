-- Probamos la consulta BETWEEN
SELECT order_id, amount
FROM orders o
WHERE o.amount BETWEEN 60 AND 100; 

-- Probamos la consulta IN
SELECT order_id, region
FROM orders o
WHERE lower(o.region) IN ('norte', 'este'); -- Es lo mismo que BETWEEN pero con cadenas

SELECT order_id, region
FROM orders o
WHERE lower(o.region) IN ('norte', 'est%')
OR o.region LIKE 'Es%';

-- Juguemos con las fechas
SELECT *
FROM orders o
WHERE o.order_date BETWEEN '2026-10-03' AND '2026-12-05';

-- Operador ORDER BY
SELECT DISTINCT order_date  -- con DISTINCT no saldran entradas con los mismos valores
FROM orders o
WHERE o.order_date BETWEEN '2026-10-03' AND '2026-12-05'
ORDER BY o.order_date DESC -- si no indicas, de base es ASC
LIMIT 5; -- va detras del ORDER BY

-- orden en funcion de dos campos
SELECT order_id, amount
FROM orders
WHERE order_status = 'pending'
ORDER BY amount DESC, order_id ASC
LIMIT 3;

