CREATE DATABASE instituto_db;

USE instituto_db;

CREATE TABLE
    aulas (
        ID INT,
        nombre VARCHAR(50),
        planta INT,
        PRIMARY KEY (ID)
    );

CREATE TABLE
    cursos (
        ID INT PRIMARY KEY,
        nombre VARCHAR(50),
        id_Aula INT REFERENCES aulas (ID)
    );