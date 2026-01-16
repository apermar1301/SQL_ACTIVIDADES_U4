CREATE DATABASE pruebas2_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

Use pruebas_db;

CREATE TABLE
    clientes (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        email VARCHAR(100) NOT NULL UNIQUE,
        telefono VARCHAR(15),
        PRIMARY KEY (ID)
    ) engine = InnoDB;

CREATE TABLE
    pedidos (
        ID INT AUTO_INCREMENT,
        id_cliente INT,
        fecha DATE NOT NULL,
        total DECIMAL(10, 2) NOT NULL,
        PRIMARY KEY (ID),
        FOREIGN KEY (id_cliente) REFERENCES clientes (ID) ON DELETE CASCADE
    ) engine = InnoDB;

INSERT INTO `clientes` (`ID`, `nombre`, `email`, `telefono`) VALUES 
(NULL, 'Ana López', 'ana.lopez@email.com', '600111222'),
(NULL, 'Carlos Pérez', 'carlos.perez@email.com', '600222333'),
(NULL, 'María García', 'maria.garcia@email.com', '600333444'),
(NULL, 'Luis Fernández', 'luis.fernandez@email.com', '600444555'),
(NULL, 'Laura Sánchez', 'laura.sanchez@email.com', '600555666'),
(NULL, 'Javier Martín', 'javier.martin@email.com', '600666777'),
(NULL, 'Elena Gómez', 'elena.gomez@email.com', '600777888'),
(NULL, 'Pablo Ruiz', 'pablo.ruiz@email.com', '600888999'),
(NULL, 'Sofía Torres', 'sofia.torres@email.com', '601111222'),
(NULL, 'Daniel Romero', 'daniel.romero@email.com', '601222333');