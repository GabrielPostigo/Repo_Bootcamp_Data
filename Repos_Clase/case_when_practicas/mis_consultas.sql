    -- SQL 03 | Completa cada consulta y ejecútala individualmente.
-- Solo SELECT. No modificar tienda.db.

-- A1. Etiqueta binaria
-- Etiqueta cada pedido como Pagado o No pagado. Muestra ID, estado y etiqueta.
-- Escribe tu consulta aquí:
SELECT order_id, order_status,
    CASE WHEN lower(order_status) = 'paid' THEN 'Pagado'
    ELSE 'No Pagado' END AS Etiqueta
FROM orders o;


-- A2. Tres tramos
-- Clasifica importe: Alto (>=100), Medio (>=60 y <100), Bajo (<60).
-- Escribe tu consulta aquí:
SELECT order_id, amount,
    CASE WHEN amount >=100 THEN 'Alto'
    WHEN amount >=60 THEN 'Medio'
    ELSE 'Bajo' END AS Importe
FROM orders o;


-- A3. Prioridad compuesta
-- Marca Revisar si el pedido está pendiente y vale al menos 60 euros; Resto si no.
-- Escribe tu consulta aquí:
SELECT order_id, order_status,
    CASE WHEN lower(order_status) = 'pending' AND amount >= 60 THEN 'Pendiente'
    ELSE 'Resto' END AS Etiqueta
FROM orders o;

-- A4. Ausencias
-- Etiqueta clientes Sin correo o Con correo.
-- Escribe tu consulta aquí:
SELECT customer_id, customer_name,
    CASE WHEN email ISNULL THEN 'Sin correo'
    ELSE 'Con Correo' END AS Etiqueta
FROM customers;

-- B1. Bandera numérica
-- Devuelve una columna es_pagado con 1 si está pagado y 0 si no. Mantén una fila por pedido.
-- Escribe tu consulta aquí:
SELECT order_id, order_status,
    CASE WHEN lower(order_status) = 'paid' THEN 1
    ELSE 0 END AS es_pagado
FROM orders o;

-- B2. Importe condicionado
-- Devuelve amount y venta_pagada: el importe si está pagado, 0 si no.
-- Escribe tu consulta aquí:
SELECT amount,
    CASE WHEN lower(order_status) = 'paid' THEN 1
    ELSE 0 END AS venta_pagada
FROM orders o;

-- B3. Sumar banderas
-- En una sola fila, cuenta todos los pedidos y los pagados sumando banderas.
-- Escribe tu consulta aquí:
SELECT SUM(amount) AS todos_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN amount END) AS pedidos_pagados
FROM orders;

-- B4. Contar sin sumar
-- Cuenta los pedidos pagados usando COUNT y CASE. Compara con COUNT de una bandera 1/0.
-- Escribe tu consulta aquí:
SELECT COUNT(order_id) AS total,
    COUNT(CASE WHEN lower(order_status) = 'paid' THEN 1 END) AS pagados
FROM orders o;

-- B5. Sumar importes
-- Calcula en una fila ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:
SELECT SUM(amount) AS todos_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN amount END) AS pedidos_pagados,
    SUM(CASE WHEN order_status = 'pending' THEN amount END) AS pedidos_pendientes
FROM orders;

-- B6. Media condicionada
-- Compara ticket medio pagado con la media que incluye ceros de los no pagados. 
-- Explica denominadores.
-- Escribe tu consulta aquí:
SELECT ROUND(AVG(amount),2) AS media_todos,
    ROUND(AVG(CASE WHEN order_status = 'paid' THEN amount END),2) AS media_pagados,
    ROUND(AVG(CASE WHEN order_status != 'paid' THEN amount END),2) AS media_NO_pagados
FROM orders;


-- C1. Conteos por región
-- Una fila por región: total pedidos, pagados, pendientes y cancelados.
-- Escribe tu consulta aquí:
SELECT region,
    COUNT(order_id) AS total_pedidos,
    COUNT(CASE WHEN lower(order_status) = 'paid' THEN 1 END) AS pagados,
    COUNT(CASE WHEN lower(order_status) = 'pending' THEN 1 END) AS pendientes,
    COUNT(CASE WHEN lower(order_status) = 'cancelled' THEN 1 END) AS cancelados
FROM orders o
GROUP BY o.region
ORDER BY total_pedidos;

-- C2. Importes por región
-- Una fila por región: ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:
SELECT region,
    SUM(CASE WHEN lower(order_status) = 'paid' THEN 1 END) AS ventas_pagadas,
    SUM(CASE WHEN lower(order_status) = 'pending' THEN 1 END) AS importe_pendiente
FROM orders o
GROUP BY o.region;


-- C3. WHERE frente a CASE
-- Compara dos informes por región: primero filtra paid con WHERE y cuenta; segundo conserva todos y cuenta paid con CASE. Incluye total de pedidos en ambos.
-- Escribe tu consulta aquí:
SELECT(SELECT COUNT(*) 
        FROM orders) AS Total,
    COUNT(o.amount) AS Pagados
FROM orders o
WHERE o.order_status = 'paid';

SELECT COUNT(order_id) AS Total,
    COUNT(CASE WHEN order_status = 'paid' THEN 1 END) AS Pagados
FROM orders o;


-- C4. Agrupar por categoría calculada
-- Cuenta pedidos por tramo Alto/Medio/Bajo usando las reglas A2.
-- Escribe tu consulta aquí:
SELECT
    CASE WHEN amount >=100 THEN 'Alto'
    WHEN amount >=60 THEN 'Medio'
    ELSE 'Bajo' END AS Tramo,
    COUNT(order_id) AS Conteo
FROM orders o
GROUP BY Tramo;

-- C5. Clasificar después de agregar
-- Etiqueta cada región como Objetivo alcanzado si sus ventas pagadas llegan a 200 euros; si no, Por debajo.
-- Escribe tu consulta aquí:
SELECT region, SUM(amount) AS Ventas,
    CASE WHEN SUM(amount) >= 200 THEN 'Alcanzado'
    ELSE 'Por debajo' END AS Objetivo
FROM orders o
GROUP BY region
ORDER BY Ventas;
-- C6. Clientes distintos condicionados
-- Por región cuenta clientes distintos totales y clientes distintos con algún pedido pagado.
-- Escribe tu consulta aquí:
SELECT region, COUNT(DISTINCT customer_id) AS cli_dif_total,
    COUNT(DISTINCT customer_id AND
    CASE WHEN lower(order_status) = 'paid' THEN 1 END) AS cli_dis_pagados
FROM orders o
GROUP BY region;

-- D1. Informe final
/*
    Construye un informe por región: 
    - total pedidos
    - pagados 
    - pendientes
    - ventas pagadas
    - ticket medio pagado
    - clientes pagadores distintos 
    - porcentaje de pedidos pagados
    
    Ordena por ventas pagadas descendente y región. 
    Explica dos conclusiones y verifica sumas globales.
*/
-- Escribe tu consulta aquí:
SELECT region,
    COUNT(order_id) AS Total_Pedidos,
    COUNT(CASE WHEN order_status = 'paid' THEN 1 END) AS Pagados,
    COUNT(CASE WHEN order_status = 'pending' THEN 1 END) AS Pendientes,
    SUM(CASE WHEN order_status = 'paid' THEN amount END) AS ventas_Pagadas,
    ROUND(AVG(CASE WHEN order_status = 'paid' THEN amount END),2) AS Ticket_medio_pagado,
    COUNT(DISTINCT CASE WHEN order_status = 'paid' THEN customer_id END) AS Clientes_Pagadores,
    ROUND((COUNT(CASE WHEN order_status = 'paid' THEN order_id END) * 100 / COUNT(order_id)), 2) AS porc_ped_Pagados
FROM orders o
GROUP BY o.region
ORDER BY ventas_Pagadas DESC, region;

