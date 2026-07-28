-- ==============================================================================
-- PRE-ENTREGA N2: PROYECTO RETAIL
-- ==============================================================================

-- 1. CREACIÓN DE LA BASE DE DATOS

CREATE DATABASE retail_project;

-- Nos aseguramos de estar en la base de datos correcta antes de crear tablas
\c retail_project;

-- ==============================================================================
-- DDL - CREACIÓN DE TABLAS (Estructura)
-- ==============================================================================

-- Se crea primero la tabla CLIENTES (no tiene claves foráneas)
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    edad INT CHECK (edad >= 18) -- Restricción CHECK 1: Edad mínima
);

-- Se crea la tabla PRODUCTOS (no tiene claves foráneas)
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL CHECK (precio > 0), -- Restricción CHECK 2: Precio positivo
    stock INT NOT NULL CHECK (stock >= 0)              -- Restricción CHECK 3: Stock no negativo
);

-- Se crea la tabla VENTAS al final (contiene claves foráneas hacia clientes y productos)
CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),        -- Restricción CHECK 4: Cantidad válida
    fecha_venta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- ==============================================================================
-- DML - INSERCIÓN DE DATOS (Transacción explícita)
-- ==============================================================================

BEGIN;

-- Insertar 5 clientes
INSERT INTO clientes (nombre, email, edad) VALUES
('Ana Martinez', 'ana.martinez@email.com', 28),
('Carlos Gomez', 'carlos.gomez@email.com', 35),
('Lucia Fernandez', 'lucia.f@email.com', 22),
('Miguel Torres', 'miguel.t@email.com', 40),
('Sofia Ruiz', 'sofia.r@email.com', 31);

-- Insertar 5 productos
INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('Laptop Pro', 'Electrónica', 1200.50, 10),
('Mouse Inalámbrico', 'Electrónica', 25.99, 50),
('Teclado Mecánico', 'Electrónica', 85.00, 30),
('Silla Ergonómica', 'Muebles', 150.00, 15),
('Escritorio de Madera', 'Muebles', 220.00, 8);

-- Insertar 5 ventas reales + 1 venta de prueba (para eliminar luego)
INSERT INTO ventas (id_cliente, id_producto, cantidad) VALUES
(1, 1, 1), -- Ana compra 1 Laptop
(2, 4, 2), -- Carlos compra 2 Sillas
(3, 2, 1), -- Lucia compra 1 Mouse
(4, 5, 1), -- Miguel compra 1 Escritorio
(5, 3, 1), -- Sofia compra 1 Teclado
(1, 2, 5); -- VENTA DE PRUEBA: Ana compra 5 Mouses (ID de venta será = 6)

COMMIT;

-- ==============================================================================
-- DML - MANTENIMIENTO DE DATOS (Actualización y Eliminación)
-- ==============================================================================

-- UPDATE masivo con WHERE: 
-- Aumentar el precio en un 10% a todos los productos de la categoría 'Electrónica'
UPDATE productos
SET precio = precio * 1.10
WHERE categoria = 'Electrónica';

-- DELETE específico con WHERE: 
-- Eliminar la venta de prueba id_venta = 6
DELETE FROM ventas
WHERE id_venta = 6;

