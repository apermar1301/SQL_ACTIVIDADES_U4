CREATE DATABASE biblioteca_db;

USE biblioteca_db;

CREATE TABLE
    autores (
        ID INT,
        nombre VARCHAR(50),
        nacionalidad VARCHAR(50),
        PRIMARY KEY (ID)
    );

CREATE TABLE
    libros (
        ID INT,
        titulo VARCHAR(100),
        anio_publicacion DATE,
        PRIMARY KEY (ID) REFERENCES autores (ID)
    );