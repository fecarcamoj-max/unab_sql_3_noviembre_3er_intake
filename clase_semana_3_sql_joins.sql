# Lláve foránea - Relación entre dos tablas.
# Estos DDL son solo de ejemplo.
create database clase_sql;
use clase_sql;
 drop table persona;
create table persona(
	id bigint not null primary key auto_increment,
	nombre text,
	apellido text
);
drop table compra;
create table compra(
	id bigint not null primary key auto_increment,
	id_persona bigint,
	producto text,
	cantidad double, # decimal 10.5 mts de cable
	precio double #
	# Establecer llave foránea
	foreign KEY (id_persona) references persona(id)
);

# FIN EJEMPLO DDL, se usa DDL DESDE GITHUB para ejemplos.

#### Materia de la S3. Consultas Avanzadas en SQL.
use clase_sql;

SELECT * FROM ventas limit 10; # Hecho.
select * from inventario limit 10;
select * from persona limit 10;

#JOIN WHERE
# Muestra las ventas con los datos de la persona (JOIN WHERE).
# Producto cartesiano, producto X, se cruzan por completo 2 tablas
# 15 filas ventas x 8 filas de persona = 120 filas.
select * from ventas, persona
where ventas.id_persona = persona.id_persona; 


# Los datos que están en A (Ventas) y los datos que están en B
# (Personas) 
# INNER JOIN (Intersección) #Lo más óptimo computacionalmente hablando..
select * from ventas 
inner join persona on persona.id_persona = ventas.id_persona ; 

# El total de ventas por cada nombre de persona.
select p.nombre, SUM(v.cantidad) from ventas as v 
inner join persona as p on p.id_persona = v.id_persona
group by p.nombre;

# Muestra TODAS LAS VENTAS y traer los datos que tengas de personas.
# LEFT JOIN (Unión a la izquierda).
select * from ventas as v 
left join persona as p on p.id_persona = v.id_persona 
;

# Muestra a todas las personas y ventas incluidas las personas que no 
# tengan ventas.
# Right Join::::
select * from ventas as v # izquierda
right join persona as p on p.id_persona  = v.id_persona; # derecha.


# SELF JOIN 

# Hacer parejas con personas que vivan en la misma ciudad.
# Forma óptima de hacer un SELF JOIN.
select * from persona; 
show columns from persona;

select * from persona as p1 
inner join persona as p2 
on p1.ciudad = p2.ciudad
where p1.id_persona != p2.id_persona;

# Operador Sindical : Union...
# Union: Existan la misma cantidad de columnas en las tablas.
select id_persona, nombre from persona
union 
select id_persona, id_producto from ventas;

#Union, elimina los duplicados fila completa.
select * from persona 
union
select * from persona;

# Union ALL: Siempre y cuando tengan la misma cantidad de columnas
# NO elimina los duplicados a diferencia de UNION (solo)
select * from persona 
union all 
select * from persona;

# Pregunta ejemplo: Muestra a las personas QUE NO TENGAN VENTAS.

select * from persona 
left join ventas on persona.id_persona = ventas.id_persona
where ventas.id_venta is NULL
; 

# Creación de vistas y tablas respaldos

# Pregunta ejemplo: Muestra a las personas QUE NO TENGAN VENTAS.

select * from persona 
left join ventas on persona.id_persona = ventas.id_persona
where ventas.id_venta is NULL
; 

create view personas_sin_ventas AS
select persona.id_persona, persona.nombre, persona.ciudad 
from persona 
left join ventas on persona.id_persona = ventas.id_persona
where ventas.id_venta is null;

select * from PERSONAS_SIN_VENTAS;

# Tablas Respaldos::::
create table ventas_respaldo as
select * from ventas;

select * from ventas_respaldo  ;

create table unab_sql.ventas_02122026 as
select * from clase_sql.ventas;

# Consultas Anidadas::::: SubConsultas

select * from 
(select id_persona, nombre from persona) as a;

# Muestra a las personas QUE NO TENGAN VENTAS.

select * from PERSONA;
select * from ventas where id_persona = 9; # La perosna 9 no tiene ventas.

select * from persona 
where persona.id_persona not in (
	select distinct id_persona from  
);

# JOIN Consulta anidada::
select * from ventas;
select * from inventario;
select * from persona;

# Mostrar las ventas con su categoría.

select * from ventas as v
inner join  
(select id_producto, categoria from inventario)
as i on i.id_producto = v.id_producto 
;

# El total de "CANTIDAD" ventas por categoría.
# Paso 1.
select * from ventas as v
inner join 
(select id_producto, categoria, precio from inventario) as i
on i.id_producto = v.id_producto;
#Paso 2.
select  
categoria, 
sum(cantidad) as total_cantidad,
sum(precio * cantidad) as total_venta_neto,
sum(precio * cantidad) * 1.19 as total_venta_iva
from ventas as v
inner join 
(select id_producto, categoria, precio from inventario) as i
on i.id_producto = v.id_producto
group by categoria order by categoria asc
;

# JOIN A 3 TABLAS.
select * from ventas;
select * from inventario;
select * from persona;

# Caso es: Mostrar la persona, la venta, y el detalle de lo comprado.
select 
p.nombre, p.correo, 
i.nombre_producto , i.precio, i.stock,
v.cantidad, v.fecha_venta, v.id_venta
from ventas as v
left join persona as p on p.id_persona = v.id_persona 
inner join inventario as i on i.id_producto = v.id_producto 
;

# Cuántas personas compraron X producto, poner el nombre del producto
# porque el gerente no conoce todos los ides o SKU de producto, y
# solo en su sucursal "Santiago".
#Paso 1:
select id_producto, count(id_persona), sum(cantidad), avg(cantidad)
from ventas group by id_producto;
# Paso 2:
select i.nombre_producto , count(v.id_persona), sum(cantidad)
, avg(cantidad)
from ventas as v
left join persona as p on p.id_persona = v.id_persona 
inner join inventario as i on i.id_producto = v.id_producto 
where p.ciudad = "Santiago"
group by v.id_producto
;

# Optimización de consultas con índices.
select * from persona;
select * from inventario; ### Vamos a insertar millones de productos.
show columns from inventario;


# Revisión de inventario::::

select count(*) from inventario;
select count(id_producto) from inventario;

select * from inventario order by id_producto desc;

select * from inventario where 
nombre_producto = "Mouse Logitech v2 1669";

# índices -> libros -> 1 Portada -> índice...
# referencia/ubicación/ -> contenido.
# Indexar los registros de la columna nombre_producto
# Objetivo: Búsqueda sea más rápida.

#Estructura de la consulta : DDL
# create index nombre_indice references tabla(columna) # 11 SEGUNDOS TIEMPO DE BUSQUEDA ANTES
create index indice_nombre_producto on inventario(nombre_producto);
# Texto : Máximo un varchar(255)
# Números.
# Fechas.
show columns from INVENTARIO;
#alter table inventario modify column nombre_producto varchar(255);
# CREATE TABLE RESPALDO AS SELECT * FROM INVENTARIO;






