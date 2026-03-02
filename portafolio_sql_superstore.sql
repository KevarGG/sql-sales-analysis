-- ============================================================
--   PORTAFOLIO SQL - ANÁLISIS DE VENTAS SUPERSTORE
--   Autor: Alfonso Arrieta
--   Herramienta: SQLite / DB Browser for SQLite
--   Dataset: Superstore Sales (9,800 registros)
-- ============================================================
-- Este archivo contiene consultas SQL organizadas por nivel
-- de complejidad para análisis de datos de ventas.
-- ============================================================


-- ============================================================
-- NIVEL 1: CONSULTAS BÁSICAS (SELECT, WHERE, ORDER BY)
-- ============================================================

-- 1.1 Vista general del dataset
-- ¿Para qué sirve? Ver cómo está estructurada la tabla antes de analizar.
SELECT * FROM train LIMIT 10;


-- 1.2 Total de registros en el dataset
-- ¿Para qué sirve? Saber con cuántos datos estamos trabajando.
SELECT COUNT(*) AS total_registros FROM train;


-- 1.3 ¿Cuáles son las categorías de productos disponibles?
-- ¿Para qué sirve? Conocer los valores únicos de una columna.
SELECT DISTINCT Category FROM train;


-- 1.4 ¿Cuáles son los segmentos de clientes?
SELECT DISTINCT Segment FROM train;


-- 1.5 ¿Cuáles son las regiones de venta?
SELECT DISTINCT Region FROM train;


-- 1.6 Filtrar ventas mayores a $1,000
-- ¿Para qué sirve? WHERE filtra filas según una condición.
SELECT 
    "Order ID",
    "Customer Name",
    Category,
    Sales
FROM train
WHERE Sales > 1000
ORDER BY Sales DESC;


-- 1.7 Ventas de la categoría Technology
-- ¿Para qué sirve? Filtrar por un valor específico de texto.
SELECT 
    "Order ID",
    "Customer Name",
    "Product Name",
    Sales
FROM train
WHERE Category = 'Technology'
ORDER BY Sales DESC;


-- 1.8 Ventas entre $500 y $1,000
-- ¿Para qué sirve? BETWEEN filtra un rango de valores.
SELECT 
    "Customer Name",
    "Product Name",
    Sales
FROM train
WHERE Sales BETWEEN 500 AND 1000
ORDER BY Sales DESC;


-- ============================================================
-- NIVEL 2: AGREGACIONES (GROUP BY, COUNT, SUM, AVG)
-- ============================================================

-- 2.1 Total de ventas por categoría
-- ¿Para qué sirve? GROUP BY agrupa filas y aplica funciones
--   como SUM o COUNT a cada grupo.
SELECT 
    Category,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(AVG(Sales), 2) AS venta_promedio
FROM train
GROUP BY Category
ORDER BY ventas_totales DESC;


-- 2.2 Total de ventas por sub-categoría
-- ¿Para qué sirve? Ir un nivel más profundo que la categoría.
SELECT 
    "Sub-Category",
    Category,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(AVG(Sales), 2) AS ticket_promedio
FROM train
GROUP BY "Sub-Category"
ORDER BY ventas_totales DESC;


-- 2.3 Ventas por segmento de cliente
-- Consumer, Corporate, Home Office
SELECT 
    Segment,
    COUNT(DISTINCT "Customer ID") AS num_clientes,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(AVG(Sales), 2) AS ticket_promedio
FROM train
GROUP BY Segment
ORDER BY ventas_totales DESC;


-- 2.4 Ventas por región
SELECT 
    Region,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(AVG(Sales), 2) AS ticket_promedio
FROM train
GROUP BY Region
ORDER BY ventas_totales DESC;


-- 2.5 Top 10 estados con más ventas
-- ¿Para qué sirve? LIMIT restringe cuántas filas devuelve el resultado.
SELECT 
    State,
    Region,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY State
ORDER BY ventas_totales DESC
LIMIT 10;


-- 2.6 Top 10 clientes con más compras
SELECT 
    "Customer Name",
    "Customer ID",
    Segment,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY "Customer ID"
ORDER BY ventas_totales DESC
LIMIT 10;


-- 2.7 Top 10 productos más rentables
SELECT 
    "Product Name",
    Category,
    COUNT(*) AS veces_vendido,
    ROUND(SUM(Sales), 2) AS ingresos_totales
FROM train
GROUP BY "Product Name"
ORDER BY ingresos_totales DESC
LIMIT 10;


-- 2.8 Modo de envío más usado
-- ¿Para qué sirve? Ver distribución porcentual con una subquery.
SELECT 
    "Ship Mode",
    COUNT(*) AS num_envios,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM train), 2) AS porcentaje
FROM train
GROUP BY "Ship Mode"
ORDER BY num_envios DESC;


-- ============================================================
-- NIVEL 3: ANÁLISIS TEMPORAL (SUBSTR para fechas)
-- ============================================================
-- NOTA IMPORTANTE: Las fechas están en formato DD/MM/YYYY como texto.
-- SQLite no las reconoce automáticamente, por eso usamos SUBSTR
-- para extraer manualmente cada parte de la fecha.
--
-- "Order Date" = '08/11/2017'
--  Posición:      1234567890
--
--  Año   → SUBSTR("Order Date", 7, 4) → '2017'
--  Mes   → SUBSTR("Order Date", 4, 2) → '11'
--  Día   → SUBSTR("Order Date", 1, 2) → '08'
-- ============================================================

-- 3.1 Ventas por año
SELECT 
    SUBSTR("Order Date", 7, 4) AS anio,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY anio
ORDER BY anio;


-- 3.2 Ventas por mes (todos los años combinados)
-- Útil para detectar estacionalidad: ¿en qué mes se vende más?
SELECT 
    SUBSTR("Order Date", 4, 2) AS mes,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY mes
ORDER BY mes;


-- 3.3 Ventas por año y mes (vista detallada)
-- ¿Para qué sirve? Ver la evolución mes a mes en cada año.
--   Resultado: 48 filas (12 meses × 4 años)
SELECT 
    SUBSTR("Order Date", 7, 4) AS anio,
    SUBSTR("Order Date", 4, 2) AS mes,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY anio, mes
ORDER BY anio, mes;


-- 3.4 Crecimiento de ventas año a año
-- ¿Para qué sirve? Ver si el negocio está creciendo o decreciendo.
SELECT 
    SUBSTR("Order Date", 7, 4) AS anio,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    COUNT(DISTINCT "Customer ID") AS clientes_unicos,
    COUNT(DISTINCT "Order ID") AS ordenes_unicas
FROM train
GROUP BY anio
ORDER BY anio;


-- 3.5 Tiempo promedio de envío por modo de envío
-- ¿Para qué sirve? julianday() convierte una fecha a número
--   para poder restar y calcular días de diferencia.
--   Primero hay que convertir DD/MM/YYYY a YYYY-MM-DD.
SELECT 
    "Ship Mode",
    ROUND(AVG(
        julianday(
            SUBSTR("Ship Date", 7, 4) || '-' || 
            SUBSTR("Ship Date", 4, 2) || '-' || 
            SUBSTR("Ship Date", 1, 2)
        ) -
        julianday(
            SUBSTR("Order Date", 7, 4) || '-' || 
            SUBSTR("Order Date", 4, 2) || '-' || 
            SUBSTR("Order Date", 1, 2)
        )
    ), 1) AS dias_promedio_envio
FROM train
GROUP BY "Ship Mode"
ORDER BY dias_promedio_envio;


-- ============================================================
-- NIVEL 4: CONSULTAS AVANZADAS (CASE WHEN, Subqueries, CTE)
-- ============================================================

-- 4.1 Clasificar clientes por volumen de compra (CASE WHEN)
-- ¿Para qué sirve? CASE WHEN es como un IF/ELSE en SQL.
--   Crea una columna nueva con categorías según condiciones.
SELECT 
    "Customer Name",
    "Customer ID",
    Segment,
    COUNT(DISTINCT "Order ID") AS total_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    CASE 
        WHEN COUNT(DISTINCT "Order ID") = 1 THEN 'Nuevo'
        WHEN COUNT(DISTINCT "Order ID") <= 3 THEN 'Recurrente'
        ELSE 'Frecuente'
    END AS tipo_cliente
FROM train
GROUP BY "Customer ID"
ORDER BY total_ordenes DESC;


-- 4.2 Resumen de tipos de cliente
-- ¿Para qué sirve? Usar la consulta anterior como subquery
--   para contar cuántos clientes hay de cada tipo.
SELECT 
    tipo_cliente,
    COUNT(*) AS num_clientes,
    ROUND(SUM(ventas_totales), 2) AS ingresos_por_tipo
FROM (
    SELECT 
        "Customer ID",
        ROUND(SUM(Sales), 2) AS ventas_totales,
        CASE 
            WHEN COUNT(DISTINCT "Order ID") = 1 THEN 'Nuevo'
            WHEN COUNT(DISTINCT "Order ID") <= 3 THEN 'Recurrente'
            ELSE 'Frecuente'
        END AS tipo_cliente
    FROM train
    GROUP BY "Customer ID"
)
GROUP BY tipo_cliente
ORDER BY num_clientes DESC;


-- 4.3 Productos con ventas por encima del promedio general
-- ¿Para qué sirve? Subquery en el WHERE para comparar
--   cada producto contra el promedio total.
SELECT 
    "Product Name",
    Category,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY "Product Name"
HAVING SUM(Sales) > (SELECT AVG(Sales) * 10 FROM train)
ORDER BY ventas_totales DESC;


-- 4.4 Análisis de ventas por categoría y región (tabla cruzada)
-- ¿Para qué sirve? CASE WHEN dentro de SUM permite pivotar
--   datos: ver categorías en filas y regiones en columnas.
SELECT 
    Category,
    ROUND(SUM(CASE WHEN Region = 'West'    THEN Sales ELSE 0 END), 2) AS West,
    ROUND(SUM(CASE WHEN Region = 'East'    THEN Sales ELSE 0 END), 2) AS East,
    ROUND(SUM(CASE WHEN Region = 'Central' THEN Sales ELSE 0 END), 2) AS Central,
    ROUND(SUM(CASE WHEN Region = 'South'   THEN Sales ELSE 0 END), 2) AS South,
    ROUND(SUM(Sales), 2) AS total_general
FROM train
GROUP BY Category
ORDER BY total_general DESC;


-- 4.5 CTE: Ventas por año con crecimiento porcentual
-- ¿Para qué sirve? CTE (WITH) es una consulta temporal con nombre
--   que puedes referenciar después como si fuera una tabla.
--   LAG() trae el valor de la fila anterior para comparar.
WITH ventas_anuales AS (
    SELECT 
        SUBSTR("Order Date", 7, 4) AS anio,
        ROUND(SUM(Sales), 2) AS ventas_totales
    FROM train
    GROUP BY anio
)
SELECT 
    anio,
    ventas_totales,
    LAG(ventas_totales) OVER (ORDER BY anio) AS ventas_anio_anterior,
    ROUND(
        (ventas_totales - LAG(ventas_totales) OVER (ORDER BY anio)) 
        * 100.0 / LAG(ventas_totales) OVER (ORDER BY anio), 
    2) AS crecimiento_pct
FROM ventas_anuales
ORDER BY anio;


-- 4.6 CTE: Top 3 productos por categoría
-- ¿Para qué sirve? ROW_NUMBER() numera filas dentro de cada grupo.
--   Combinado con PARTITION BY Category, numera los productos
--   del 1 al N dentro de cada categoría, permitiendo sacar el top N.
WITH productos_ranked AS (
    SELECT 
        "Product Name",
        Category,
        ROUND(SUM(Sales), 2) AS ventas_totales,
        ROW_NUMBER() OVER (
            PARTITION BY Category 
            ORDER BY SUM(Sales) DESC
        ) AS ranking
    FROM train
    GROUP BY "Product Name", Category
)
SELECT 
    ranking,
    Category,
    "Product Name",
    ventas_totales
FROM productos_ranked
WHERE ranking <= 3
ORDER BY Category, ranking;


-- ============================================================
-- NIVEL 5: ANÁLISIS DE NEGOCIO (KPIs clave)
-- ============================================================

-- 5.1 KPIs generales del negocio
-- ¿Para qué sirve? Resumen ejecutivo en una sola consulta.
SELECT 
    COUNT(DISTINCT "Order ID")    AS total_ordenes,
    COUNT(DISTINCT "Customer ID") AS total_clientes,
    COUNT(DISTINCT "Product ID")  AS total_productos,
    ROUND(SUM(Sales), 2)          AS ingresos_totales,
    ROUND(AVG(Sales), 2)          AS ticket_promedio,
    ROUND(MAX(Sales), 2)          AS venta_maxima,
    ROUND(MIN(Sales), 2)          AS venta_minima
FROM train;


-- 5.2 Ticket promedio por segmento y región
SELECT 
    Segment,
    Region,
    COUNT(*) AS num_ordenes,
    ROUND(AVG(Sales), 2) AS ticket_promedio,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY Segment, Region
ORDER BY ticket_promedio DESC;


-- 5.3 Ciudades con mayor potencial (alto volumen y ticket alto)
SELECT 
    City,
    State,
    Region,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(AVG(Sales), 2) AS ticket_promedio
FROM train
GROUP BY City
HAVING COUNT(*) >= 20
ORDER BY ventas_totales DESC
LIMIT 15;


-- 5.4 Detección de estacionalidad: mejor trimestre por año
-- ¿Para qué sirve? Identificar en qué trimestre se concentran
--   las ventas, útil para planificar campañas o inventario.
SELECT 
    SUBSTR("Order Date", 7, 4) AS anio,
    CASE 
        WHEN SUBSTR("Order Date", 4, 2) IN ('01','02','03') THEN 'Q1'
        WHEN SUBSTR("Order Date", 4, 2) IN ('04','05','06') THEN 'Q2'
        WHEN SUBSTR("Order Date", 4, 2) IN ('07','08','09') THEN 'Q3'
        ELSE 'Q4'
    END AS trimestre,
    COUNT(*) AS num_ordenes,
    ROUND(SUM(Sales), 2) AS ventas_totales
FROM train
GROUP BY anio, trimestre
ORDER BY anio, trimestre;


-- ============================================================
-- FIN DEL ARCHIVO
-- Consultas desarrolladas sobre el dataset Superstore Sales
-- Para portafolio de Análisis de Datos - Workana
-- ============================================================
