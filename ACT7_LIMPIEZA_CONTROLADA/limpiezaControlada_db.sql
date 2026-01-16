CREATE DATABASE limpiezaControlada_db;

USE limpiezaControlada_db;

CREATE TABLE
    usuarios (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        email VARCHAR(100) UNIQUE NOT NULL,
        PRIMARY KEY (ID)
    );

-- Renombra una tabla.
RENAME TABLE usuarios to usuario;

-- Eliminar una columna.
ALTER TABLE usuario
DROP COLUMN email;

-- Elimina una tabla intermedia.
CREATE TABLE
    tablaIntermedia (ID INT, PRIMARY KEY (ID));

DROP TABLE tablaIntermedia;

-- Elimina una base de datos de práctica
CREATE DATABASE practica_db;

DROP DATABASE practica_db;