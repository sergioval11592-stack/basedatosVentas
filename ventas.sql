create DATABASE VENTAS;

-- se utiliza use para seleccionar la base de datos donde se va a trabajar--

USE VENTAS;

-- se utiliza create table para crear la tabla en este caso clientes para almacenar la informacion de los clientes--

CREATE TABLE CLIENTES (
    ID_cliente INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, apellido VARCHAR (100) not null,numero_telefono varchar (20));


    CREATE TABLE productos ( 
        ID_producto int AUTO_INCREMENT PRIMARY KEY, nombre_producto VARCHAR (100) not null, precio DECIMAL (10,2) not NULL, stock int not NULL);

        CREATE TABLE empleados ( ID_empleado INT auto_increment primary key, nombre varchar (100)not null, puesto varchar (100));

      CREATE TABLE venta (ID_ventas INT AUTO_INCREMENT PRIMARY KEY, fecha DATE NOT NULL, ID_cliente INT not NULL, ID_empleado INT, 
      CONSTRAINT fk_ventas_cliente FOREIGN KEY (ID_cliente) REFERENCES clientes (ID_cliente),
      CONSTRAINT fk_ventas_empleado FOREIGN KEY ( id_empleado) REFERENCES empleados(ID_empleado));
   

-- se usa show tables para ver todas las tablas existentes--

SHOW TABLES;

USE ventas;

-- se utiliza el insert into para insertar registros dentro de la tabla seleccionada, en este caso en la tabla de clintes--

INSERT INTO clientes ( nombre, apellido, numero_telefono ) VALUES ("juan","perez","4491234567"),("maria","lopez","4492345678"), 
("carlos","hernandez","4493456789"),
("ana","martinez","4494567890"), ("luis","garcia","4495678901");

INSERT INTO productos (id_producto,nombre_producto,precio,stock) VALUES ("101","laptop hp",12500,10),("102","mouse logitec",350,25),("103","teclado mecanico",850,15),
("104","monitor samsunng",3200,8),("105","audifonos sony",1100,20);

INSERT INTO empleados (nombre,puesto) values ("roberto sanchez","vendedor"),("laura torres","administradora"),("pedro ramirez","vendedor");

-- utilizamos DESCRIBE para ver la estructura de la tabla de la cual se quiere obtener informacion, en este caso empleados--

DESCRIBE empleados; 

INSERT INTO venta (fecha,id_cliente,id_empleado) values ("2026-11-05","1","1"),('2026-11-05',2,3),("2026-11-06",1,1),("2026-11-06",4,3)
,("2026-11-06",3,1);

SHOW TABLES;

CREATE TABLE detalle_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (id_venta)
        REFERENCES venta(id_ventas),
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);


INSERT INTO venta (fecha, id_cliente, id_empleado)
VALUES
('2026-11-05', 1, 1),
('2026-11-05', 2, 3),
('2026-11-06', 1, 1),
('2026-11-06', 4, 3),
('2026-11-06', 3, 1);

INSERT INTO detalle_ventas (id_venta, id_producto, cantidad)
VALUES
(1, 101, 1),
(1, 102, 2),
(2, 103, 1),
(3, 104, 1),
(3, 105, 2),
(4, 102, 1),
(5, 101, 1);


DESCRIBE venta;

DESCRIBE detalle_ventas;


SHOW TABLES;

SELECT * FROM venta;

SELECT * FROM detalle_ventas;

USE ventas;

SELECT * from  clientes;

-- se utiliza el where para buscar un valor en una tabla, tambien utilizamos el delet para eliminar algun dato en este caso registro 3 de la tabla clientes--

DELETE FROM clientes where id_cliente =3;

INSERT INTO clientes (id_cliente,nombre, apellido, numero_telefono) VALUES (3,"carlos","hernandez","4493456789");


SELECT * FROM productos;

-- se utiliza el or, que sirve para seleccionar datos donde el stock sea mayor o igual a 15 o precio mayor a 200-
select * from productos where stock>= 15 OR precio > 200;

-- se utiliza el and, que sirve para selecccionar datos que contengan stock mayor de 10 y mayor a 300-

SELECT * FROM productos WHERE stock>=10 AND precio >300;

-- se utiliza el not, donde muestra productos que no sean mayores de 1100-

SELECT * from productos WHERE NOT precio >1100;

SELECT * FROM productos;

-- se usa like, que sirve para realizar una busqueda especifica con los datos incluidos en este caso ico-

select * from productos where nombre_producto like "%ico%";

SELECT * FROM  productos;

-- se usa in, sirve para buscar datos que contengan datos especificos de una columna en este caso que tengan los id 101,102,104-

SELECT* FROM productos WHERE ID_producto IN (101,102,104);

SELECT* from productos;

-- se utiliza el between, sirve para buscar datos de un hasta otro--

select * from productos where precio between 350 and 1100;

SELECT * FROM venta;

-- se utiliza order by asi como asc, nos sirve para ordenar datos y el asc para hacerlo de manera descendiente--
 
SELECT * FROM venta ORDER BY ID_cliente ASC; 

-- se utiliza order by asi como desc, aqui utilizamos el desc para oredenar los datos seleccionados de manera descendiente--

SELECT * FROM venta ORDER BY ID_cliente DESC;


SELECT * from detalle_ventas;

-- se utiliza GOUP BY que sirve para agrupar los datos que necesitemos de una tabla--

SELECT id_venta, COUNT(*) AS cantidad FROM detalle_ventas GROUP by id_venta;


SELECT* FROM productos;

-- en esta consulta utilizamos having que sirve para filtrar grupos dependiendo los datos que necesitemos--

SELECT ID_producto, SUM(stock) AS stock_total
FROM productos
GROUP BY id_producto HAVING SUM(stock) > 10;

-- utilizamos count para contar cuantos registros tenemos en una columna de cualquier tabala de nuestra base de datos-

SELECT COUNT(*) AS stock FROM productos;

-- se utiliza sum para sumar los valores de una columna-

SELECT SUM(stock) FROM productos;

-- se utiliza el AVG para sacar el promedio de una columna numerica-

SELECT AVG(precio) FROM productos;

-- se utiliza max para saber cual es el valor mas alto de una columna-

SELECT MAX(precio) FROM productos;

-- se utiliza min para encontrar el valor mas bajo de una columna-

SELECT MIN(precio) FROM productos;

-- se utiliza inner join para relacionar tablas que tienen una campo en comun, en esete caso la tabla venta y la tabla clientes--


SELECT
    clientes.nombre,
    clientes.apellido,
    venta.ID_ventas,
    venta.fecha
FROM clientes clientes
INNER JOIN venta venta
ON clientes.ID_cliente = venta.ID_cliente;


-- utilizamos left join para mostrar todos los registros de la tabla que esta a la izquierda aunque no tenga coninsidencia en la tabla de la derevcha-

SELECT
    clientes.nombre,
    clientes.apellido,
    venta.ID_ventas
FROM clientes clientes
LEFT JOIN venta venta
ON clientes.ID_cliente = venta.ID_cliente;

-- utilizamos right join para mostrar todos los registros de la tabla que esta al lado derecho--

SELECT
    clientes.nombre,
    venta.ID_ventas
FROM clientes clientes
RIGHT JOIN venta venta
ON clientes.ID_cliente = venta.ID_cliente;



SELECT * FROM clientes;

SELECT * FROM venta;

SELECT * FROM productos;

SELECT nombre_producto,stock FROM productos;

UPDATE productos SET precio=850 WHERE id_producto=102;

UPDATE productos set precio=350 WHERE id_producto=102;








