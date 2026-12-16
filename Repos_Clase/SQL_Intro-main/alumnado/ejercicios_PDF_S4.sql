/* 
    == Ejercicios P1 | Auditoría de completitud ==
*/

-- Regiones con dos o más pedidos.
SELECT region, COUNT(order_id) AS Pedidos
FROM orders o
GROUP BY o.region
HAVING COUNT(order_id) >= 2;

-- Regiones con ventas pagadas superiores a 100.
SELECT o.region, SUM(o.amount) AS ventas
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.region
HAVING ventas > 100;

-- Clientes con pedidos pagadas totales superiores a 100.
SELECT o.customer_id, SUM(o.amount) AS gastado
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.customer_id
HAVING gastado > 100;

-- Clientes con dos o más pedidos pagados.
SELECT o.customer_id AS Cliente, COUNT(o.customer_id) AS Pedidos
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.customer_id
HAVING Pedidos >= 2;


/* 
    == Ejercicios P1 | Auditoría de completitud ==
*/
-- Une clientes y pedidos.
SELECT o.order_id AS Pedido, c.customer_name AS Cliente
FROM orders o
INNER JOIN customers c
ON o.customer_id == c.customer_id;

-- Filtra pedidos pagados tras el cruce.
SELECT o.order_id AS Pedido,
    c.customer_name AS Cliente,
    o.order_status AS Estado
FROM orders o
INNER JOIN customers c
ON o.customer_id == c.customer_id
WHERE o.order_status = 'paid';

-- Une pedidos y líneas.
SELECT o.order_id AS Pedido,
    i.item_id AS Item, 
    i.quantity AS Cantidad,
    i.price AS Coste
FROM orders o
INNER JOIN order_items i
ON o.order_id == i.order_id;

-- Compara número de filas antes y después.


-- Compara SUM(amount) antes y después del JOIN.

