-- SQL 03 | Completa cada consulta y ejecútala individualmente.
-- Solo SELECT. No modificar tienda.db.

-- A1. Etiqueta binaria
-- Etiqueta cada pedido como Pagado o No pagado. Muestra ID, estado y etiqueta.
-- Escribe tu consulta aquí:


-- A2. Tres tramos
-- Clasifica importe: Alto (>=100), Medio (>=60 y <100), Bajo (<60).
-- Escribe tu consulta aquí:


-- A3. Prioridad compuesta
-- Marca Revisar si el pedido está pendiente y vale al menos 60 euros; Resto si no.
-- Escribe tu consulta aquí:


-- A4. Ausencias
-- Etiqueta clientes Sin correo o Con correo.
-- Escribe tu consulta aquí:


-- B1. Bandera numérica
-- Devuelve una columna es_pagado con 1 si está pagado y 0 si no. Mantén una fila por pedido.
-- Escribe tu consulta aquí:


-- B2. Importe condicionado
-- Devuelve amount y venta_pagada: el importe si está pagado, 0 si no.
-- Escribe tu consulta aquí:


-- B3. Sumar banderas
-- En una sola fila, cuenta todos los pedidos y los pagados sumando banderas.
-- Escribe tu consulta aquí:


-- B4. Contar sin sumar
-- Cuenta los pedidos pagados usando COUNT y CASE. Compara con COUNT de una bandera 1/0.
-- Escribe tu consulta aquí:


-- B5. Sumar importes
-- Calcula en una fila ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:


-- B6. Media condicionada
-- Compara ticket medio pagado con la media que incluye ceros de los no pagados. Explica denominadores.
-- Escribe tu consulta aquí:


-- C1. Conteos por región
-- Una fila por región: total pedidos, pagados, pendientes y cancelados.
-- Escribe tu consulta aquí:


-- C2. Importes por región
-- Una fila por región: ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:


-- C3. WHERE frente a CASE
-- Compara dos informes por región: primero filtra paid con WHERE y cuenta; segundo conserva todos y cuenta paid con CASE. Incluye total de pedidos en ambos.
-- Escribe tu consulta aquí:


-- C4. Agrupar por categoría calculada
-- Cuenta pedidos por tramo Alto/Medio/Bajo usando las reglas A2.
-- Escribe tu consulta aquí:


-- C5. Clasificar después de agregar
-- Etiqueta cada región como Objetivo alcanzado si sus ventas pagadas llegan a 200 euros; si no, Por debajo.
-- Escribe tu consulta aquí:


-- C6. Clientes distintos condicionados
-- Por región cuenta clientes distintos totales y clientes distintos con algún pedido pagado.
-- Escribe tu consulta aquí:


-- D1. Informe final
-- Construye un informe por región: total pedidos, pagados, pendientes, ventas pagadas, ticket medio pagado, clientes pagadores distintos y porcentaje de pedidos pagados. Ordena por ventas pagadas descendente y región. Explica dos conclusiones y verifica sumas globales.
-- Escribe tu consulta aquí:

