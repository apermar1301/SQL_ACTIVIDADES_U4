CREATE DATABASE rrhh_db;

USE rrhh_db;

CREATE TABLE
    departamento (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(50) NOT NULL,
        ciudad VARCHAR(50) NOT NULL,
        -- KEY n rst
        PRIMARY KEY (ID)
    );

CREATE TABLE
    empleado (
        ID INT AUTO_INCREMENT,
        id_departamento INT,
        dni VARCHAR(9) UNIQUE NOT NULL,
        nombre VARCHAR(50) NOT NULL,
        fechaNacimiento DATE NOT NULL,
        sueldo DECIMAL(10, 2) NOT NULL,
        -- KEY n rst
        PRIMARY KEY (ID),
        FOREIGN KEY (id_departamento) REFERENCES departamento (ID) ON DELETE SET NULL
    );