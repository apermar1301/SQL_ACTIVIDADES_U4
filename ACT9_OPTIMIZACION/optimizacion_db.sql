CREATE DATABASE IF NOT EXISTS optimizacion_db engine = InnoDB DEFAULT CHARSET = utf8mb4;

USE optimizacion_db;

CREATE TABLE
    productos (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        categoria VARCHAR(100) NOT NULL,
        precio DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (precio >= 0),
        stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
        PRIMARY KEY (ID)
    );

-- Utilizar índices con prefijos idx_
CREATE INDEX idx_nombre ON productos (nombre);

-- Crea un índice `UNIQUE`.
CREATE UNIQUE INDEX idx_nombre_categoria_unica ON productos (nombre, categoria);

-- Crea un índice compuesto.
CREATE INDEX idx_nombre_precio ON productos (categoria, precio, nombre);

-- Elimina un índice.
DROP INDEX idx_nombre ON productos;