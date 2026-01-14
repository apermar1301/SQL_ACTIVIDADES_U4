Create database rrhh_db;

Use rrhh_db;

CREATE table
    departamento (
        id INT auto_increment,
        nombre varchar(50) not null,
        ciudad varchar(50) not null,
        -- key n rst
        Primary Key (id)
    );

Create table
    empleado (
        id INT auto_increment,
        id_departamento INT,
        dni varchar(9) unique not null,
        nombre varchar(50) not null,
        fechaNacimiento DATE not null,
        sueldo DECIMAL(10, 2) not null,
        -- key n rst
        Primary key (id),
        foreign key (id_departamento) references departamento (id) on delete set null
    );