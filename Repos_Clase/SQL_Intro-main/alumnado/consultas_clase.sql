SELECT *			-- Selecciona todos las columnas
FROM customers c 	-- De la tabla customers (que le asignamos alias c)
limit 5;			-- que nos muestre solo los 5 primeros registros

-- Lo mismo, pero, solo devuelve las columnas indicadas
SELECT order_id, customer_id, amount 
FROM orders o 
LIMIT 5;

-- Uso de AS para cambiar el nombre de la columna devuelta
SELECT order_id, amount AS importe_euros  -- sin AS también hace el mismo efecto
FROM orders o 
LIMIT 5;

-- Crear una columna calculada
SELECT order_id,
	amount,
	amount * 0.10 AS tasa_simulada
FROM orders o
LIMIT 5;

-- ejemplo WHERE
SELECT order_id, customer_id, amount 
FROM orders o 
WHERE o.order_status == 'pending';

-- WHERE pero no recuerdo el estado
SELECT order_id, customer_id, amount 
FROM orders o 
WHERE o.order_status LIKE 'p%';		-- aquel estado que empiece con p
									-- si pones 'pend%g', te devuelve todo lo que empieza con 'pend'
									-- y termina por 'g'

-- Comparar pedidos 101 y 102
SELECT *
FROM orders o
WHERE o.order_id BETWEEN 101 AND 102;	-- IN (101, 102) <-- version alternativa

-- Abrir customers e identificar al cliente asociado
SELECT *
FROM orders o
INNER JOIN customers c
WHERE o.customer_id = c.customer_id;

-- Condiciones
SELECT order_id, customer_id, amount 
FROM orders o 
WHERE (o.order_status = 'pending' OR o.order_status = 'cancelled')	-- condición de OR
	AND o.amount >= 50;												-- condición de AND
-- En este caso, por el parentesis, OR tiene prioridad

-- Sin separación de parentesis
SELECT order_id, customer_id, amount 
FROM orders o 
WHERE o.order_status = 'pending' 
	OR o.order_status = 'cancelled'
	AND o.amount >= 50;
-- AND tiene prioridad antes que OR

-- Operador NOT
SELECT order_id, customer_id, amount 
FROM orders o 
WHERE NOT o.order_status = 'cancelled'		-- aquí != también valdrían			


-- Muestra los pedidos cuyo estado sea paid.
SELECT *
FROM orders o
WHERE o.order_status = 'paid';

-- Muestra los pedidos de región Norte.
SELECT *
FROM orders o
WHERE o.region = 'Norte';

-- Muestra los pedidos con importe inferior a 60 €.
SELECT *
FROM orders o
WHERE o.amount < 60;

-- Muestra los pedidos paid de importe superior a 100 €.
SELECT *
FROM orders o
WHERE o.order_status = 'paid' 
	AND o.amount>100;

-- Muestra los pedidos pendientes o cancelados que tengan importe de al menos 50 €. Usa paréntesis.
SELECT *
FROM orders o
WHERE (o.order_status = 'pending' OR o.order_status = 'cancelled')
	AND o.amount >= 50
-- Explica cuál de las consultas anteriores necesita OR y por qué.

-- Reto final individual
SELECT order_id as identificador,
		customer_id AS cliente,
		order_status AS estado, 
		amount AS Importe_a_pagar
FROM orders o
WHERE upper(o.region) = 'SUR' 				-- Hacemos que sea todo en mayus para que coincida
	AND lower(o.order_status)='pending'		-- Hacemos que sea todo en minus para que coincida
	AND o.amount>=60;

/*
	- Devuelve los pedidos 102, 106 y 110
	- Ha devuelto un total de 3 registros
	- Como interpretación que puedo darle es que hay
*/

-- Mismo ejercico pero revertiendo la condición
SELECT order_id as identificador,
		customer_id AS cliente,
		order_status AS estado, 
		amount AS Importe_a_pagar
FROM orders o
WHERE NOT (upper(o.region) != 'SUR'
	OR lower(o.order_status) !='pending'
	OR o.amount < 60);


WITH variables_dummies AS (
	SELECT order_id, order_status,
		CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END AS paid_dummie,
		CASE WHEN order_status = 'pending' THEN 1
		ELSE 0 END pending_dummie,
		CASE WHEN order_status = 'cancelled' THEN 1
		ELSE 0 END cancelled_dummie,
		CASE WHEN order_status IS NULL THEN 1
		ELSE 0 END status_null_dummie
	FROM orders o
)

SELECT COUNT(*) AS pedidos,
	SUM(o.amount) AS total_amount,
	SUM(d.paid_dummie) AS pedidos_pagados,
	SUM(o.amount * d.paid_dummie) AS paid_amount
FROM orders o
INNER JOIN variables_dummies as d
ON o.order_id = d.order_id;

-- Filtrado de grupos

-- Regiones con ventas superiores a 150
SELECT region, SUM(amount) AS ventas
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.region 
HAVING SUM(o.amount) >= 150
ORDER BY o.region;

/*
	Importante, HAVING solo se usa habiendo hecho una agrupación(GROUP BY)
*/

-- CLientes recurrentes (más de 3 pedidos)
SELECT customer_id, COUNT(*) AS pedidos
FROM orders o 
GROUP BY o.customer_id
HAVING COUNT(*) >= 3
ORDER BY o.customer_id;

-- Sacar la relacion 1:1 o 1:n entre orders y order_items
SELECT COUNT(*) AS Registros,
	COUNT(DISTINCT i.order_id) AS Ordenes
FROM order_items i;

/*
	Devuelve que hay 30 registros de objetos, pero 15 IDs de pedidos
	Esto indica que la relación 1:n	
*/

-- == Inner Joins ==

-- Muestre el pedido, el nombre del cliente y el coste
SELECT o.order_id, c.customer_name, o.amount
FROM orders o 
INNER JOIN customers c
ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Muestra cada pedido, con sus productos y precio asignado
SELECT o.order_id, i.item_id, i.price
FROM orders o 
INNER JOIN order_items i
ON o.order_id = i.order_id 
ORDER BY i.item_id;

-- 
SELECT SUM(o.amount) AS suma_duplicada
FROM orders o JOIN order_items i
ON o.order_id = i.order_id;