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

