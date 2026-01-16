CREATE DATABASE vistasConsulta_db;

USE vistasConsulta_db;

CREATE TABLE
    departamentos (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        ubicacion VARCHAR(100) NOT NULL,
        PRIMARY KEY (ID)
    );

CREATE TABLE
    empleados (
        ID INT AUTO_INCREMENT,
        nombre VARCHAR(100) NOT NULL,
        idDepartamento INT NOT NULL,
        salario DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (salario >= 0),
        PRIMARY KEY (ID),
        FOREIGN KEY (idDepartamento) REFERENCES departamentos (ID) ON DELETE RESTRICT ON UPDATE CASCADE
    );

-- Vista que combina datos de varias tablas.
CREATE VIEW
    v_empleados_departamento AS
SELECT
    e.nombre AS empleado_nombre,
    d.nombre AS departamento_nombre,
    e.salario AS salario,
    d.ubicacion
FROM
    empleados e
    JOIN departamentos d ON e.idDepartamento = d.id;

-- Vista que oculta columnas sensibles (salario).
CREATE VIEW
    v_empleados_departamento_restringido AS
SELECT
    e.nombre AS empleado_nombre,
    d.nombre AS departamento_nombre,
    d.ubicacion
FROM
    empleados e
    JOIN departamentos d ON e.idDepartamento = d.id;

-- Vista que filtra datos (empleados con salario > 5000).
CREATE VIEW
    v_empleados_departamento_salario_alto AS
SELECT
    e.nombre AS empleado_nombre,
    d.nombre AS departamento_nombre,
    e.salario AS salario,
    d.ubicacion
FROM
    empleados e
    JOIN departamentos d ON e.idDepartamento = d.id
WHERE
    e.salario > 5000;

-- Consulta a una vista.
SELECT
    *
FROM
    v_empleados_departamento;

SELECT
    *
FROM
    v_empleados_departamento_restringido;

SELECT
    *
FROM
    v_empleados_departamento_salario_alto;