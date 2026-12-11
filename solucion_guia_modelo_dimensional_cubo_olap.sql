use olap_ventas; 

# 1.-  Obtener el total de ventas por producto.

select dp.producto_id, dp.nombre_producto, 
SUM(total_venta)
from 
fact_ventas fv 
inner join dim_producto dp on dp.producto_id = fv.producto_id 
group by dp.producto_id, dp.nombre_producto ;

# . Calcular el total de ventas por categoría de producto
select dp.categoria  , sum(fv.total_venta )
from fact_ventas fv
inner join dim_producto dp on dp.producto_id = fv.producto_id 
group by dp.categoria
;

# 3. Mostrar el total de ventas por mes.
select dt.anio, dt.mes, dt.nombre_mes,  sum(fv.total_venta )
from fact_ventas fv 
inner join dim_tiempo dt on dt.tiempo_id = fv.tiempo_id 
group by dt.anio, dt.mes, dt.nombre_mes 
;

select * from dim_tiempo dt ;

# 4. Obtener las ventas totales por ciudad.
select * from dim_cliente dc ;
select * from fact_ventas fv ;

select dc.ciudad, sum(fv.total_venta ) from fact_ventas fv 
inner join dim_cliente dc on dc.cliente_id = fv.cliente_id 
group by dc.ciudad ;

#5. Calcular la cantidad total vendida por producto y mes.
select 
dp.nombre_producto, dt.anio, dt.mes, dt.nombre_mes,
SUM(fv.total_venta ) as total_venta, SUM(fv.cantidad )
from fact_ventas fv 
inner join dim_tiempo dt on fv.tiempo_id = dt.tiempo_id 
inner join dim_producto dp on fv.producto_id = dp.producto_id
group by dp.nombre_producto, dt.anio, dt.mes, dt.nombre_mes
;

#6. Mostrar las ventas totales por cliente y año.
select  
dc.nombre_cliente , dt.anio, sum(fv.total_venta)
from fact_ventas fv 
inner join dim_cliente dc on fv.cliente_id = dc.cliente_id  
inner join dim_tiempo dt on fv.tiempo_id = dt.tiempo_id
group by dc.nombre_cliente , dt.anio
;
# 7. Obtener el total de ventas por trimestre.
select dt.anio, dt.trimestre, sum(fv.total_venta ) 
from fact_ventas fv 
inner join dim_tiempo dt on fv.tiempo_id = dt.tiempo_id 
group by dt.anio, dt.trimestre 
;

# 8. Mostrar las ventas por producto 
# incluyendo el total general utilizando ROLLUP.

select 
dp.nombre_producto , sum(fv.total_venta )
from fact_ventas fv 
inner join dim_producto dp on dp.producto_id = fv.producto_id 
group by  dp.nombre_producto 
with rollup
;

select sum(TVENTA) from 
(
select 
dp.nombre_producto , sum(fv.total_venta ) as TVENTA
from fact_ventas fv 
inner join dim_producto dp on dp.producto_id = fv.producto_id 
group by  dp.nombre_producto 
) as TABLA_DEMO;

#9. Obtener los 3 productos con mayor monto de ventas.
select 
dp.nombre_producto, sum(fv.total_venta)
from fact_ventas fv 
inner join dim_producto dp 
on dp.producto_id = fv.producto_id
group by dp.nombre_producto 
order by sum(fv.total_venta ) desc
limit 3;

# 10. Mostrar las ventas totales por categoría de producto 
# y ciudad.

select  
dp.categoria, dc.ciudad, sum(fv.total_venta )
from fact_ventas fv 
inner join dim_producto dp on dp.producto_id = fv.producto_id 
inner join dim_cliente dc on dc.cliente_id = fv.cliente_id
group by dp.categoria, dc.ciudad
;
/*
 * 
6. Mostrar las ventas totales por cliente y año.
7. Obtener el total de ventas por trimestre.
8. Mostrar las ventas por producto incluyendo el total general utilizando ROLLUP.
9. Obtener los 3 productos con mayor monto de ventas.
10. Mostrar las ventas totales por categoría de producto y ciudad.
 * */
