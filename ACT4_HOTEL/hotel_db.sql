CREATE DATABASE hotel_db;

USE hotel_db;

CREATE TABLE
    clientes (
        ID INT AUTO_INCREMENT,
        pasaporte VARCHAR(9) UNIQUE NOT NULL,
        nombre VARCHAR(50) NOT NULL DEFAULT 'INVITADO',
        -- KEY n rst
        PRIMARY KEY (ID)
    );

CREATE TABLE
    habitaciones (
        ID INT AUTO_INCREMENT,
        numero INT UNIQUE NOT NULL,
        piso INT NOT NULL,
        precioNoche DECIMAL(8, 2) NOT NULL CHECK (precioNoche > 0),
        -- KEY n rst
        PRIMARY KEY (ID)
    );

CREATE TABLE
    reservas (
        idCliente INT NOT NULL,
        idHabitacion INT NOT NULL,
        fechaEntrada DATE NOT NULL DEFAULT (CURRENT_DATE),
        noches INT NOT NULL DEFAULT 1 CHECK (noches > 0),
        -- KEY n rst
        PRIMARY KEY (idCliente, idHabitacion, fechaEntrada),
        FOREIGN KEY (idCliente) REFERENCES clientes (ID) ON DELETE CASCADE ON UPDATE CASCADE,
        FOREIGN KEY (idHabitacion) REFERENCES habitaciones (ID) ON DELETE CASCADE ON UPDATE CASCADE
    );