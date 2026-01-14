create database biblioteca_db;

Use biblioteca_db;

CREATE table
    autores (
        id INT,
        nombre varchar(50),
        nacionalidad varchar(50),
        Primary Key (id)
    );

CREATE table
    libros (
        id INT,
        titulo varchar(100),
        anio_publicacion DATE,
        Primary Key (id) REFERENCES autores (id)
    );