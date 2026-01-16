CREATE DATABASE tienda_db;

USE tienda_db;

CREATE TABLE
    clientes (
        ID INT AUTO_INCREMENT,
        email VARCHAR(100) UNIQUE NOT NULL,
        nombre VARCHAR(50) NOT NULL,
        fechaAlta DATE NOT NULL DEFAULT (CURRENT_DATE),
        -- KEY n rst
        PRIMARY KEY (ID)
    );

CREATE TABLE
    direcciones (
        ID INT AUTO_INCREMENT,
        idCliente INT NOT NULL,
        calle VARCHAR(100) NOT NULL,
        ciudad VARCHAR(50) NOT NULL,
        cp INT NOT NULL,
        -- KEY n rst
        PRIMARY KEY (ID),
        FOREIGN KEY (idCliente) REFERENCES clientes (ID) ON DELETE CASCADE ON UPDATE CASCADE
    );

CREATE TABLE
    productos (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        precio DECIMAL(10, 2) NOT NULL CHECK (precio > 0),
        stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
        -- KEY n rst
        PRIMARY KEY (ID)
    );

CREATE TABLE
    pedidos (
        ID INT AUTO_INCREMENT,
        idCliente INT NOT NULL,
        idDireccion INT NOT NULL,
        fechaPedido DATE NOT NULL DEFAULT (CURRENT_DATE),
        estado VARCHAR(50) NOT NULL CHECK (
            estado IN ('PENDIENTE', 'ENVIADO', 'ENTREGADO', 'CANCELADO')
        ),
        -- KEY n rst
        PRIMARY KEY (ID),
        FOREIGN KEY (idCliente) REFERENCES clientes (ID) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (idDireccion) REFERENCES direcciones (ID) ON DELETE restrict
    );

CREATE TABLE
    lineaPedido (
        idPedido INT NOT NULL,
        idProducto INT NOT NULL,
        cantidad INT NOT NULL CHECK (cantidad > 0),
        precioUnitario DECIMAL(10, 2) NOT NULL CHECK (precioUnitario > 0),
        -- KEY n rst
        PRIMARY KEY (idPedido, idProducto),
        FOREIGN KEY (idPedido) REFERENCES pedidos (ID) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (idProducto) REFERENCES productos (ID) ON DELETE restrict
    );