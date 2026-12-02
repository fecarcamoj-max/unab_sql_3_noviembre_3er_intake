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

# Unir dos tablas y sacar los duplicados. 

# Union ALL

# Muestra a las personas QUE NO TENGAN VENTAS.
	
# Creación de vistas y tablas respaldos

# Consultas Anidadas:::::

# JOIN Consulta anidada::


# Creación de vista::::
	
# Optimización de consultas con índices.

