create database limpiezaControlada_db;
use limpiezaControlada_db;

create table usuarios (
    id INT auto_increment,
    nombre VARCHAR(100) not null,
    email VARCHAR(100) unique not null,
    PRIMARY KEY (id)
);


-- Renombra una tabla.
rename table usuarios to usuario;

-- Eliminar una columna.
Alter table usuario drop column email;

-- Elimina una tabla intermedia.
create table tablaIntermedia(id Int, Primary key (id));

drop table tablaIntermedia;

-- Elimina una base de datos de práctica
Create database practica_db;
drop database practica_db;