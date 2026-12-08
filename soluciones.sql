-- ══════════════════════════════════════════
-- RetailChain — UNION y UNION ALL
-- Autor: Felipe Baraybar	
-- Fecha: 08/12/2026
-- ══════════════════════════════════════════
-- ── CONSULTA 1: UNION ────────────────────
-- Reporte de Catálogo Unificado
-- Pregunta de negocio: ¿Qué productos únicos comercializa
-- la empresa en toda su red de sucursales?
-- Operador: UNION (elimina filas completamente duplicadas)
-- [Tu consulta aquí]
Select id_producto,nombre_producto, categoria from inventario_sucursal_norte
union
Select id_producto,nombre_producto, categoria from inventario_sucursal_sur
-- Auditoría de Stock Total
-- Pregunta de negocio: ¿Cuántos registros físicos de stock
-- existen en total entre ambas sucursales?
-- Operador: UNION ALL (mantiene todos los registros incluyendo duplicados)
Select id_producto,nombre_producto, categoria from inventario_sucursal_norte
union all
Select id_producto,nombre_producto, categoria from inventario_sucursal_sur
-- ── CONSULTA 3: COMPARACIÓN DE RESULTADOS ─
-- Ejecutá estas dos consultas para comparar cuántas filas
-- devuelve cada operador y explicá la diferencia en tu README

--union
SELECT COUNT(*) AS filas_union     FROM (Select id_producto,nombre_producto, categoria from inventario_sucursal_norte
union
Select id_producto,nombre_producto, categoria from inventario_sucursal_sur)     AS resultado_union;

--union all
SELECT COUNT(*) AS filas_union_all FROM (Select id_producto,nombre_producto, categoria from inventario_sucursal_norte
union all
Select id_producto,nombre_producto, categoria from inventario_sucursal_sur) AS resultado_union_all;
