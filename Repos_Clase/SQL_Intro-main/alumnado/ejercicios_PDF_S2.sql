/* 
    == Ejercicios P1 | Buscar registros ==
    - Pedidos entre 75 y 110 euros, incluidos.
    - Pedidos de Sur u Oeste usando IN.
    - Clientes cuyo nombre empieza por B.
    - Pedidos del 4 al 6 de diciembre de 2026.
*/

SELECT *
FROM orders o
WHERE o.amount BETWEEN 75 AND 110;

SELECT *
FROM orders o
WHERE o.region IN('Sur', 'Oeste');

SELECT *
FROM customers cu 
WHERE cu.customer_name LIKE 'B%';

SELECT *
FROM orders o
WHERE o.order_date BETWEEN '2026-12-04' AND '2026-12-06';


/* 
    == Ejercicios P2 | Construir Prioridades ==
    - Ordena los pedidos por importe ascendent
    - Obtén los cinco pedidos pagados de mayor importe
    - Muestra los estados distintos en orden alfabético
    - Obtén las combinaciones distintas de región y estado.
*/

SELECT *
FROM orders o
ORDER BY amount;

SELECT *
FROM orders o
ORDER BY o.amount DESC
LIMIT 5;

SELECT DISTINCT order_status AS Estado 
FROM orders o
ORDER BY o.order_status;

SELECT DISTINCT region, order_status
FROM orders o
ORDER BY o.region, o.order_status

/* 
    == Ejercicios P3 | Auditoría de completitud ==
    - Localiza clientes sin correo
    - Localiza clientes con correo registrado.
    - Busca correos que terminan en @example.com
    - Muestra todos los clientes con COALESCE y alias contacto
    - Comprueba si existen pedidos con importe NULL.
*/

SELECT *
FROM customers c
WHERE c.email IS NULL;

SELECT *
FROM customers c
WHERE c.email IS NOT NULL;

SELECT *
FROM customers c
WHERE c.email LIKE '%@example.com';

SELECT customer_id,
    COALESCE(email, 'Sin correo') AS Contacto
FROM customers c;

SELECT *
FROM orders o
WHERE o.amount IS NULL;

/* 
    == Reto Personal ==
    Prioriza los tres pedidos pendientes más caros de Sur o Norte,
    con importe entre 60 y 150 euros (incluidos). 
    Identifica también los clientes sin correo.
    - Consulta 1: identificador, cliente e importe con alias; orden estable
    - Consulta 2: identificador y nombre de clientes sin correo.
    - Entrega ambas consultas, número de filas y dos conclusiones.
*/

SELECT c.customer_id AS identificador,
    email AS cliente, 
    amount AS importe
FROM customers c, orders o
ORDER BY o.amount;

SELECT customer_id AS identificador,
    customer_name AS nombre
FROM customers c
WHERE c.email IS NULL;
