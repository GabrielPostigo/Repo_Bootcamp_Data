/* 
    == Ejercicios P1 | Crear categorías ==
    - Clasifica pedidos en alto (>=100) y resto
    - Crea tres tramos: <60, 60–99.99, >=10
    - Etiqueta clientes con y sin correo.
*/

SELECT order_id, amount,
CASE WHEN amount >= 100 THEN 'Alto'
    ELSE 'Resto' END AS Coste
FROM orders;

SELECT order_id, amount,
CASE WHEN amount >= 100 THEN 'Alto'
    WHEN amount >= 60 THEN 'Medio'
    ELSE 'Bajo' END AS Coste
FROM orders;

SELECT customer_id, customer_name,
CASE WHEN email IS NULL THEN 'Sin correo'
    ELSE 'Con correo' END AS tiene_email
FROM customers;

/* 
    == Ejercicios P2 | Métricas globales ==
    • Cuenta todos los pedidos y solo los pagados.
    • Calcula suma, media, mínimo y máximo de los pagados.
    • Compara COUNT(*) y COUNT(email) en customers.
    • Explica el denominador de AVG
*/

SELECT COUNT(*) AS Pedidos, 
    COUNT(CASE WHEN order_status = 'paid' THEN 1 END) AS Pagados
FROM orders;

SELECT SUM(amount) AS Total,
    ROUND(AVG(amount)) AS Media,
    MIN(amount) AS Minimo,
    MAX(amount)
FROM orders o
WHERE o.order_status = 'paid';

SELECT COUNT(*) AS Clientes,
    COUNT(email) AS Tiene_email
FROM customers;
-- En custormers.email hay un nulo, por lo que no lo cuenta, por eso da diferente

/* 
    == Ejercicios P3 | Métricas por segmento ==
    • Cuenta pedidos por estado.
    • Calcula ventas pagadas por región.
    • Calcula ticket medio pagado por región.
    • Cuenta clientes distintos por región.
    • Compara suma de ventas regionales con total global
*/

SELECT order_status, 
    COUNT(*) AS Pedidos
FROM orders o
GROUP BY o.order_status
ORDER BY o.order_status;

SELECT region,
    SUM(amount) AS Ventas
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.region
ORDER BY o.region;

SELECT region,
    AVG(amount) AS Media
FROM orders o
WHERE o.order_status = 'paid'
GROUP BY o.region
ORDER BY o.region;


/* 
    == Reto Individual ==

    Entrega un resumen de ventas pagadas por región: pedidos, clientes distintos, ventas y
    ticket medio. Ordena por ventas y explica dos conclusiones.

    • Entrega las consultas y sus resultados.
    • Explica qué representa cada fila.
    • Justifica las decisiones con cifras
*/

SELECT region AS Region,
    COUNT(DISTINCT customer_id) AS Clientes, 
    COUNT(order_id) AS Pedidos,
    SUM(amount) AS Ventas,
    ROUND(AVG(amount), 2) AS Ticket_medio
FROM orders o
WHERE lower(o.order_status) = 'paid'
GROUP BY o.region
ORDER BY Ventas DESC;

/*  
    Cada fila representa numero de pedidos, 
    numero de clientes distintos, ventas totales 
    y ticket medio de cada region
*/

-- Variante con UNION(aun no visto) dada por Raul
SELECT *
FROM (
        SELECT
            region, COUNT(DISTINCT customer_id) AS Clientes, COUNT(order_id) AS Cantidad_pedidos, SUM(amount) AS Ventas_totales, AVG(amount) AS Ticket_medio
        FROM orders
        WHERE
            order_status = 'paid'
        GROUP BY
            region
        UNION ALL
        SELECT 'Total', COUNT(DISTINCT customer_id), COUNT(order_id), SUM(amount), AVG(amount)
        FROM orders
        WHERE
            order_status = 'paid'
    )
ORDER BY
    CASE
        WHEN region = 'Total' THEN 1
        ELSE 0
    END,
    Ventas_totales DESC;
