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