# Diccionario de datos · Tienda digital, ST2-B
Unidad: pedido entregado; por construcción un pedido por cliente. 60 observaciones sintéticas. Los primeros 11 registros conservan los valores de pago y satisfacción de ST2-A; las variables cuantitativas son nuevas y simuladas.

| Variable | NOIR | Naturaleza / unidad | Significado y cautela |
|---|---|---|---|
| id_pedido | N | Identificador | Clave de pedido, no promediar |
| id_cliente | N | Identificador | Clave del cliente (uno por pedido) |
| metodo_pago | N | Categoría | Bizum, Tarjeta, PayPal, Transferencia; 2 ausentes |
| satisfaccion | O | Categoría ordenada 1–5 | 1 muy baja; 5 muy alta; no asumir distancias iguales |
| tipo_envio | N | Categoría | Estándar o Exprés |
| entrega_dias | R | Magnitud continua, días | Tiempo transcurrido registrado; 2 ausentes; valores extremos documentados |
| importe_eur | R | Magnitud continua, EUR, redondeada | Importe bruto no negativo; 2 ausentes; 480 EUR es un importe alto simulado |
| incidencias | R | Conteo entero no negativo | Cero = ninguna incidencia; 1 ausente; Pandas puede mostrar decimal por NA |
| temperatura_c | I | Continua, °C | Medición ambiental del almacén; 1 ausente; no CV |
| causa_retraso | N | Texto | Causa documentada en dos retrasos simulados; vacío no prueba ausencia de causa |

En el caso pequeño de la presentación, los ocho primeros tiempos son 2, 3, 3, 4, 4, 4, 5 y 19 días. El retraso de 19 se simula como retención aduanera. El dataset ampliado incluye una incidencia de transporte de 14,5 días. No eliminar ninguno de oficio. Las cifras no son evidencia de un negocio real.

El generador se incorpora en `02_laboratorio_equipos.ipynb`; su CSV exportado conserva las mismas 60 filas. No es necesario leer ficheros en esta sesión. El dataset se puede reutilizar en análisis bivariante: cruzar pago/satisfacción, envío/duración, importe/duración e incidencias/duración, conservando el significado de cada escala. Los patrones fueron diseñados de forma sintética y no demuestran causalidad.
