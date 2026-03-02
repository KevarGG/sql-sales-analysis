# 📊 Análisis de Ventas con SQL — Superstore Dataset

Análisis exploratorio y de negocio sobre un dataset de ventas retail con 9,800 registros, usando SQL puro en SQLite.

---

## 🛠️ Herramientas utilizadas
- **SQLite** — motor de base de datos
- **DB Browser for SQLite** — entorno de ejecución
- **Dataset:** Superstore Sales (9,800 registros, 18 columnas)

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|--------|-------------|
| `train.csv` | Dataset original con los datos de ventas |
| `portafolio_sql_superstore.sql` | Todas las consultas SQL organizadas por nivel |

---

## 🔍 ¿Qué se analizó?

### 🟢 Nivel 1 — Consultas básicas
- Vista general del dataset
- Filtros por categoría, rango de ventas y segmento

### 🟡 Nivel 2 — Agregaciones
- Ventas totales por categoría, región y segmento
- Top 10 clientes, productos y estados más rentables
- Distribución porcentual por modo de envío

### 🟠 Nivel 3 — Análisis temporal
- Ventas por año y por mes
- Crecimiento anual del negocio
- Tiempo promedio de envío por modalidad

### 🔴 Nivel 4 — Consultas avanzadas
- Clasificación de clientes con `CASE WHEN`
- Tabla cruzada categoría × región
- Crecimiento porcentual año a año con `LAG()`
- Top 3 productos por categoría con `ROW_NUMBER()`

### 🔵 Nivel 5 — KPIs de negocio
- Resumen ejecutivo: órdenes, clientes, ticket promedio
- Análisis de estacionalidad por trimestre
- Ciudades con mayor potencial de ventas

---

## 📈 Principales hallazgos

- **Technology** es la categoría más rentable con $827K en ventas y ticket promedio de $456
- **West y East** concentran el 60% de los ingresos totales
- Las ventas crecieron de **$479K en 2015 a $722K en 2018**
- **Q4 (oct-dic)** es consistentemente el trimestre más fuerte del año
- El **60% de los envíos** usa Standard Class con 5 días promedio de entrega
- **Phones y Chairs** son las sub-categorías más rentables

---

## 🚀 Cómo usar este proyecto

1. Descarga el archivo `train.csv`
2. Abre **DB Browser for SQLite**
3. Importa el CSV: `File → Import → Table from CSV file`
4. Abre el archivo SQL: `File → Open SQL file`
5. Selecciona cualquier consulta y presiona **F5** para ejecutarla

---

## 👤 Autor

**Alfonso Arrieta**  
Analista de Datos | SQL · Power BI · Python  
📧 Disponible en [Workana](https://www.workana.com)
