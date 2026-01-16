CREATE DATABASE evolucionDiseno_db;

USE evolucionDiseno_db;

-- Tabla usuarios inicial
CREATE TABLE
    usuarios (
        dni INT NOT NULL,
        idDireccion INT NULL,
        PRIMARY KEY (dni)
    );

-- 1️ Añadir un nuevo atributo
ALTER TABLE usuarios ADD nombre VARCHAR(50) NOT NULL;

-- 2️ Cambiar el nombre del atributo
ALTER TABLE usuarios CHANGE nombre nombreCompleto VARCHAR(50) NOT NULL;

-- 3️ Cambiar tipo de atributo
ALTER TABLE usuarios MODIFY nombreCompleto VARCHAR(100) NOT NULL;

-- 4️ Añadir restricción nueva (ya dni es PK, si quisieras UNIQUE sería redundante)
-- ALTER TABLE usuarios ADD CONSTRAINT uq_dni UNIQUE (dni); 

-- opcional
-- 5️ Crear tabla relacionada
CREATE TABLE
    direcciones (
        ID INT AUTO_INCREMENT,
        direccion VARCHAR(100) NOT NULL,
        PRIMARY KEY (ID)
    );

-- 6️ Añadir FK
ALTER TABLE usuarios ADD CONSTRAINT fk_usuario_direccion FOREIGN KEY (idDireccion) REFERENCES direcciones (ID) ON DELETE SET NULL;