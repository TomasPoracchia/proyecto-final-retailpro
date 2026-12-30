USE Ventas_Tech_DB;

-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: juntar ventas, clientes, productos y categorías en una sola tabla para llevarla a Power BI.
SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS cliente,
    c.ciudad,
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN productos p ON v.id_producto = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;
-- Hallazgo: Salen las 10 ventas de marzo 2024 con cliente, ciudad, producto y categoría. Los montos más altos están en Computación, sobre todo por la Laptop Pro 15 y el Monitor 4K 27.

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: buscar clientes registrados que todavía no hicieron ninguna compra.
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
-- Hallazgo: Hay 2 clientes sin compras (Julián Ortiz y Sofía Paz), los dos registrados a fines de marzo. CRM los puede contactar con algún descuento de bienvenida para que hagan su primer pedido.

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: ver qué productos del catálogo no tuvieron movimiento.
SELECT
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos p
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL;
-- Hallazgo: Solo 1 producto quedó sin ventas: Webcam HD (Accesorios, $65). El área de producto debería revisar si el precio está alto o si le falta difusión para que empiece a rotar.

-- Consulta 4: Consolidado por período (UNION ALL)
-- Propósito: comparar cuánto se facturó en la primera y en la segunda semana de marzo usando UNION ALL.
SELECT periodo, SUM(total) AS total_periodo
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 1' AS periodo
    FROM ventas
    WHERE fecha_venta <= '2024-03-10'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 2' AS periodo
    FROM ventas
    WHERE fecha_venta > '2024-03-10'
) AS consolidado
GROUP BY periodo;
-- Hallazgo: La Semana 1 facturó más que la Semana 2 ($3.620 contra $2.824), con una diferencia de $796 a favor de la primera semana.
