# Proyecto Final - RetailPro (Data Analytics)

Repositorio del proyecto de análisis de datos para **RetailPro** sobre la base de datos `Ventas_Tech_DB` en SQL Server (SSMS).

## Estructura del repositorio

- `modulo-3/ventas_tech_db.sql`: Script DDL y DML para crear las 4 tablas (`categorias`, `clientes`, `productos`, `ventas`), insertar los 25 registros iniciales y validar la carga.
- `modulo-4/m4_consultas_negocio.sql`: Consultas SQL de negocio (resumen mensual, ranking de productos, clientes recurrentes y comparativa contra el promedio de facturación) con hallazgos principales.

## Pasos de ejecución (SQL Server / SSMS)

1. Abrir **SQL Server Management Studio (SSMS)** y conectarse al servidor local.
2. Crear la base de datos (solo la primera vez):
   ```sql
   CREATE DATABASE Ventas_Tech_DB;
   ```
3. Abrir y ejecutar completo (`F5`) el archivo `modulo-3/ventas_tech_db.sql`. El script es re-ejecutable y devuelve 4 tablas de validación (4, 5, 6 y 10 filas).
4. Abrir y ejecutar completo (`F5`) el archivo `modulo-4/m4_consultas_negocio.sql` para obtener las 4 consultas de métricas de negocio.
