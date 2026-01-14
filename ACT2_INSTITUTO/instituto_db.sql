CREATE database instituto_db;

Use instituto_db;

CREATE table
    aulas (
        id INT,
        nombre varchar(50),
        planta INT,
        Primary key (id)
    );

CREATE table
    cursos (
        id INT Primary key,
        nombre varchar(50),
        id_Aula INT REFERENCES aulas (id)
    );