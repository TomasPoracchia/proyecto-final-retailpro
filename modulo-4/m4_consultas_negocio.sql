USE Ventas_Tech_DB;

-- Consulta 1: Resumen ejecutivo mensual
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

-- Consulta 2: Ranking de productos (Top 5)
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- Consulta 3: Clientes recurrentes
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- Consulta 4: Productos por encima o por debajo del promedio de facturación
WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_por_producto)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS rendimiento
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

-- === HALLAZGOS ===
-- 1. Alta concentración de ingresos: solo 2 de los 6 productos (ID 1 y ID 3) superan el promedio de facturación por producto ($1.074) y concentran el 76,8% de las ventas totales ($4.950 de $6.444).
-- 2. Volumen vs. facturación: el producto 2 es el más vendido en unidades (13 unidades), pero por su bajo precio unitario quedó 5° en el ranking con $364, muy por debajo del promedio.
-- 3. Recurrencia pareja pero gasto desigual: los 5 clientes son recurrentes con 2 pedidos cada uno, aunque los clientes 1 ($2.640) y 5 ($2.100) representan el 73,6% de la facturación total.
