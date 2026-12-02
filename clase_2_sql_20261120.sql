-- Esto es un comentario...
# Esto también es un comentario.
-- DDL : Data Definition Language.
-- Crear una bds llamada unab_sql.
create database unab_sql;
drop database unab_sql;
-- Mostrar las bases de datos:
show databases;
-- Seleccionar la bds a utilizar.
use unab_sql;
-- Mostrar tablas de la bds seleccionada.
show tables;
-- Crear una tabla en la bds. DDL
create table persona(
	id bigint primary key auto_increment,
	nombre TEXT,
	apellido TEXT,
	fecha_nacimiento DATE, # YYYY-MM-DD
	apodo varchar(10), #texto de max 10 caracteres.,
	estado_cuenta int(1) not null default 1 #1 activo, 0 NO activo
);
#DDL
insert into persona 
(nombre, apellido, fecha_nacimiento, apodo, estado_cuenta)
values 
("Felipe", 'Cárcamo', "1993-04-26", "felipeacj", 1);

insert into persona
(id, nombre, apellido, fecha_nacimiento, apodo)
values 
(2, "Raul", "Ezter", "1995-03-02", "raulito");

#### Precaución al momento de hacer una transacción en SQL.
start transaction;
insert into persona (nombre, apellido, fecha_nacimiento, apodo)
values
("fabian", "cst", "2026-01-01", "fb"),
("valentina", "prd", "1990-01-01", "vl"),
("marta", "vera", "1950-06-25", "mt")
;
commit; #Confirmar los cambios
rollback; #Volver atrás

#UPDATE -> Actualizar registros:...
start transaction;
update persona set 
	estado_cuenta = 0, 
	fecha_nacimiento = "1980-01-01"
	;
rollback;

# DELETE
start transaction;
delete from persona; 
rollback;

# DROP TABLE persona;
# ALTER TABLE..... Modificar una tabla y sus columnas.

alter table persona
	modify column apodo varchar(20) unique, #Restricción para apodo único.
	add column pais varchar(2) default "CL",#CL, AR, BR, BL
	add column ultimo_acceso datetime null,  #YYYY-MM-DD HH:mm:ss
	drop estado_cuenta
;

#TEST INSERT UNIQUE
insert persona (apodo) 
VALUES
("raulito2");

# DML - SELECT. Consultas a tabla única.
select * from persona;
#Llamar a columnas específicas:::
select nombre, apodo from persona;
# Mostrar Hora del servidor.
select NOW(); #UTC
#MOSTRAR VALORES SIN LLAMAR A UNA TABLA:::
select "TEXTO", 123, "2026-01-01";

# SENTENCIA LIMIT -> LIMITAR LA MUESTRA DE INFORMACIÓN.
select * from PERSONA limit 3;

#Sentencias de Operaciones SQL: COUNT, SUM, MIN, MAX, STD, AVG
# Contar la cantidad de registros que hay dentro de la bds.
select COUNT(*) from persona;
# misma consulta a una columna en específico agregando un alias
select COUNT(id) as total_registros from persona;
#SUMAR LOS VALORES DE LOS IDS, PROMEDIO DE LOS IDS.
select SUM(id) as suma_ids, AVG(id) as prom_ids from persona;
#MAX de la columna, MIN de la col, Desviación estándar.
select MAX(id) as max_id, MIN(id) as min_id, std(id) desv_std_id 
from persona;
# MAX, MIN aplicar a campos fecha:
select max(fecha_nacimiento) reciente, min(fecha_nacimiento) longevo
from persona;
# Operaciones aritméticas:::
select 1+2, 2*2, 10/2, 10-8, id * id, id * 100
from persona;



# SENTENCIA WHERE -> Filtrar información.
# Muestra a la persona con id 12.
select * from persona where id = 12;
# Muestra a la persona con id 12 y a la persona con id 11
select * from persona where id = 12 and id = 11; #Incorrecto
select * from persona where id = 12 or id = 11; #correcto
select * from persona where id in (11, 12); #correcto
#Comparación con fechas.
select * from persona where fecha_nacimiento = "1990-01-01";
#Operaciones sobre fechas que también se pueden aplicar a los 
# filtros where:
select month(fecha_nacimiento), year(fecha_nacimiento)
from persona;
# Mostrar a las personas que hayan nacido en enero.
select * from persona where month(fecha_nacimiento) = 1;
# Mostrar a las personas que hayan nacido en 2026
select * from persona where year(fecha_nacimiento) = 2026;

# Aplicar rangos a los filtros. > <, >=, <=, between (entre)
select * from persona where id > 9; # ]9, +]
select * from persona where id >= 9;# [9, +]
select * from persona where id < 9; # [-, 9[ 
select * from persona where id <= 9;# [-, 9]
# Años:
select * from persona where year(fecha_nacimiento) >= 2000;

#Rangos con límites, de inicio a fin. AND y.
#Caso: Mostrar a las personas que tengan un id entre 10 y 20.
select * from persona where id >= 10 and id <= 20;
select * from persona where id between 10 and 20;

#Caso: Mostrar a las personas entre 2000 y 2030.
select * from persona where fecha_nacimiento >= "2000-01-01"
and fecha_nacimiento <= "2030-01-01";

select * from persona where fecha_nacimiento between 
"2000-01-01" and "2030-01-01";

select * from persona where year(fecha_nacimiento) between 
2000 and 2030;

# Comparar textos....
select * from persona;
# Mostrar a las personas con nombre marta.
select * from persona where nombre = "marta";
select * from persona where nombre = "MARTA";
select * from persona where nombre = "Marta";
# Mostrar si es que un texto está contenido en la columna.
# Mostrar si en el nombre la persona tiene una vocal a.
select * from persona where nombre like "%a%";
# Mostrar a los nombres que parten con la letra R.
select * from persona where nombre like "r%";
#Mostrar a los nombres que terminen con la letra N.
select * from persona where nombre like "%n";

/*
 * Función de fecha
FECHA() MySQL DATE() extrae la parte de fecha de una
expresión de fecha.
DATEDIFF() MySQL DATEDIFF() devuelve el número de días entre dos
fechas o fechas y tiempos.
CURDATE() En MySQL, el CURDATE() devuelve la fecha actual.
YEAR() MySQL YEAR() devuelve el año para una fecha determinada.
MONTH() MySQL MONTH() devuelve el mes correspondiente a la fecha
dentro de un rango del 1 al 12 (enero a diciembre).
 * */
#DATE -> Si viene en Datetime, lo deja en date.
select DATE("2026-01-03 21:00:15");
#DATEDIFF()
select datediff("2026-11-25", "2026-01-01") as dias;
select datediff("2026-01-01", "2026-11-25");
select ABS(datediff("2026-01-01", "2026-11-25"));

#Comparaciones de NULL y NOT NULL.
#Caso: Mostrar a las personas que no tienen nombre.
select * from persona where nombre = "";
#correcto:
select * from persona where nombre is null;

#Caso Mostrar a las personas que sí tengan un nombre registrado.
#( QUE NO SEAN NULOS.)
select * from persona where nombre is not null;

#!=, <> distinto de ó NO IGUAL.
# Caso: Mostrar a todos menos a fabian.
select * from persona where nombre != "fabian";
select * from persona where nombre <> "fabian";
select * from persona where nombre not in ("fabian");

#Distinct = Mostrar los registros sin repetir.
insert into persona (nombre, apodo)
values ("marta", "marta1"), ("marta", "marta2"),
("marta", "marta3");

select * from PERSONA;
select distinct * from persona;
select distinct nombre from persona;

#Order By = Ordenar los resultados por una col en específico.
#Ordenar por id de manera ascendente.
select * from persona order by id; #asc
#Ordenar por id de manera descendente.
select * from persona order by id desc;
# Mostrar a las personas por orden alfabético ascendente.
select * from persona order by nombre asc;
# Mostrar a las personas por order nacimiento (mayor a menor).
select * from persona order by fecha_nacimiento desc;

# Caso real: Traer solo a la última persona registrada.
select * from persona order by id desc limit 1;


# Operaciones reemplazo, concatenado.
#Mostrar a las personas con nombre y apellido en un campo.
select CONCAT(nombre, " ", apellido) as nombrecompleto 
from persona;
# Reemplazo:
# Caso: Reemplaza la a por un 4 Y no muestres los nulos
# ni repeticiones.
select DISTINCT
	replace(
		replace(nombre, "a", "4"), "i", "2") 
from persona where nombre is not null;

# Muestra los nombres sin repetir, y cuenta cuantas veces están 
# repetidos....
select * from persona;
# Traer el primer nombre, más el conteo de todos los registros.
# Analítica: Por lo general es un error.
# Otros SGBD, no permiten esta consulta
select nombre, count(*) from persona;


# GROUP BY - Agrupación.
# Muestra los nombres sin repetir, y cuenta cuantas veces están 
# repetidos....
select nombre, count(*) from persona 
group by nombre;

# Muestra los nombres sin repetir, y cuenta cuantas veces están 
# repetidos, muestra el id máximo, el id mínimo
# el promedio del id, suma de los ides ....
select nombre, count(id), max(id), min(id), avg(id), sum(id) 
from persona 
group by nombre;

# Aplicar filtros sobre las operaciones de agrupación.
# Caso, Mostrar solo al nombre que se repite más de una vez.
# Respuesta: HAVING 
select 
nombre, count(id)
from persona
#filtro de las columnas -> WHERE.
group by nombre 
#Filtro después de la agrupación.
having COUNT(id) > 1;

##### MYSQL / MARIADB, Totales... WITH ROLLUP -> exclusivo del curso.
select nombre, count(id), sum(id)
from persona
group by nombre 
with rollup # después del group by y antes del having
having sum(id) > 10
;





























