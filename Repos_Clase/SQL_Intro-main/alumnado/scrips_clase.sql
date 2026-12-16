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

-- Crear categorias (CASE WHEN)
SELECT order_id, amount,            -- la coma antes del CASE
CASE WHEN amount >= 100 THEN 'Alto'
    WHEN amount >= 60 THEN 'Medio'
    ELSE 'Bajo' END AS ticket
FROM orders ORDER BY order_id;

/*  
    Mirando por encima, CASE WHEN es similar a If Else de Python.

    Cuando usamos 'END AS' establecemos el nombre de la columna 
    en la que mostrara las categorias establecidas    
*/

-- Usar las categorias para detectar ausencias
SELECT customer_id, CASE WHEN email IS NULL
    THEN 'Sin correo'ELSE 'Con correo' END AS contacto
FROM customers ORDER BY customer_id

-- Métricas globales
SELECT COUNT(*) AS pedidos, 
    SUM(amount) AS ventas,
    AVG(amount) AS ticket_medio             -- con ROUND(AVG(amount)) sale redondeado
FROM orders WHERE order_status = 'paid';

/*
    Esto genera una tabla con la cantidad de pedidos
    La suma total del coste de esos pedidos
    La media de los costes de los pedidos
    Que cumplan con el estado 'paid'
*/

-- Extremos
SELECT MIN(amount) AS minimo,
    MAX(amount) AS maximo
FROM orders WHERE order_status = 'paid';
-- Devuelve los pedidos pagados con mayor y menor coste

-- Contar ausencias
SELECT COUNT(*) AS clientes, 
    COUNT(email) AS correos
FROM customers;
/* 
    Devuelve la cantidad de clientes registrados y 
    cuantos tienen un correo vinculado, lo cual permite
    ver cuantos hay que no tengan un correo
*/

-- Métricas por Segmento

-- Valores por region
SELECT region, COUNT(*) AS pedidos, 
    SUM(amount) AS ventas
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY ventas DESC, region;
/*
    Se selecciona la columna de Region, 
    se cuentan la cantidad de pedidos, lamada 'pedidos'
    y la suma total de Pagos, llamada 'Ventas'.
    Se selecciona que sea solo aquellos que tengan de estado 'paid', 
    se agrupan los resultados en base a los valores de 'Region'
    Se ordenan los resultados de 'Ventas' (Descendiente) y por 'Region'
*/

-- Version alternativa
SELECT order_status,
    SUM(amount),
    SUM(CASE WHEN region = 'Norte' THEN amount END) AS ventas_Norte,
    SUM(CASE WHEN region = 'Sur' THEN amount END) AS ventas_Sur,
    SUM(CASE WHEN region = 'Este' THEN amount END) AS ventas_Este,
    SUM(CASE WHEN region = 'Oeste' THEN amount END) AS ventas_Oeste
FROM orders o
GROUP BY o.order_status;


-- Clientes por region
SELECT region, COUNT(*) AS pedidos,
    COUNT(DISTINCT customer_id) AS clientes
FROM orders 
GROUP BY region
ORDER BY region;
