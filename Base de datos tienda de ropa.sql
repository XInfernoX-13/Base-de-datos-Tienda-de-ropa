CREATE DATABASE tienda_ropa;
\c tienda_ropa

CREATE TABLE cliente (
    dni VARCHAR(9) PRIMARY KEY,
    telefono VARCHAR(15),
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    correo_electronico VARCHAR(100));
    
CREATE TABLE proveedor (
    id_proveedor INT PRIMARY KEY,
    nombre VARCHAR(50),
    telefono VARCHAR(15),
    especializacion VARCHAR(30));
    
CREATE TABLE ropaje (
    id_ropaje INT PRIMARY KEY,
    tipo VARCHAR(30),
    modelo VARCHAR(50),
    marca VARCHAR(50),
    color_principal VARCHAR(30),
    color_secundario VARCHAR(30),
    talla VARCHAR(10),
    seccion VARCHAR(20),
    unidades INT,
    precio_base DECIMAL(6,2),
    descuento INT,
    precio_actual DECIMAL(6,2),
    id_proveedor INT,
    FOREIGN KEY (id_proveedor) REFERENCES proveedor(id_proveedor));
    
CREATE TABLE trabajador (
    dni VARCHAR(9) PRIMARY KEY,
    telefono VARCHAR(15),
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    correo_electronico VARCHAR(100),
    salario INT,
    puesto VARCHAR(30));
    
CREATE TABLE horario_trabajador (
    dni_trabajador VARCHAR(9),
    dia DATE,
    hora_entrada TIME,
    hora_salida TIME,
    FOREIGN KEY (dni_trabajador) REFERENCES trabajador(dni));

INSERT INTO trabajador VALUES
(12345678S, 630621360, Samuel, Tahiche, samuel.tienda@gmail.com, 1400, Cajero),
(23456789V, 674248260, Victor, Arrecife, victor.tienda@gmail.com, 1500, Reponedor),
(34567890E, 640804684, Ezequiel, La Villa, ezequiel.tienda@gmail.com, 1700, Supervisor);

INSERT INTO horario_trabajador VALUES
(12345678S, '2024-05-06', '09:00', '15:00'),
(23456789V, '2024-05-06', '15:00', '21:00'),
(34567890E, '2024-05-06', '08:00', '16:00');

INSERT INTO cliente VALUES
(45678912A, '622334455', 'Laura Morales', 'Arrecife', laura.m@gmail.com),
(56789123B, '633445566', 'Daniel Pérez', 'Teguise', daniel.p@gmail.com),
(67891234C, '644556677', 'Andrea López', 'San Bartolomé', andrea.l@gmail.com);

INSERT INTO proveedor VALUES
(1, 'Moda Canarias', '928111222', 'Casual'),
(2, 'Estilo Urbano', '928333444', 'Formal'),
(3, 'SportWear Pro', '928555666', 'Deportiva');

INSERT INTO ropaje VALUES
(1, 'Camiseta', 'Básica', Nike, 'Blanco', 'Negro', 'M', 'Hombre', 40, 20.00, 10, 18.00, 3),
(2, 'Pantalón', 'Vaquero', Levis, 'Azul', 'Azul oscuro', 'L', 'Hombre', 25, 45.00, 15, 38.25, 2),
(3, 'Vestido', 'Verano', Zara, 'Rojo', 'Blanco', 'S', 'Mujer', 30, 50.00, 20, 40.00, 1);

Ejemplo de ALTER: 
ALTER TABLE cliente
ADD edad INT;

Ejemplo de UPDATE:
UPDATE cliente
SET edad = 22
WHERE dni = '45678912A';
