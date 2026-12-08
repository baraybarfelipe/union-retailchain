# union-retailchain
1)En la clausula union, devuelve 11 filas, ya que elimina los duplicados de Producto 103, 104, 106 (tambien hubiera eliminado el 111 si solo pedía el nombre y categoria en la clausula select. Pero el producto_id es distinto)
En la clausula union all, devuelve 14 filas, ya que incluye los duplicados de los productos que descartó la sentencia UNION. 
2)La operación que hace que consuma más recursos es identificar que filas coinciden en todas sus columnas y las descarta. Por eso Union All es más eficiente, simplemente selecciona todas las filas.
3) Union lo usaría para ver todos los clientes que realizaron compras en distintos medios, sin repetir.
Union All lo citaría para ver qué clientes realizaron compras en distintos medios y repetirlos en casos de que así sea.
4)All queries combined using a UNION, INTERSECT or EXCEPT operator must have an equal number of expressions in their target lists.
Ese sería el error, no son tablas exactamentes iguales en terminos de estructura. Por eso no puede unirlas
