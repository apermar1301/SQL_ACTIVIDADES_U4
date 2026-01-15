Create database hotel_db;

use hotel_db;

create table
    clientes (
        id INT auto_increment,
        pasaporte varchar(9) unique not null,
        nombre varchar(50) not null Default 'INVITADO',
        -- key n rst
        Primary key (id)
    );

Create table
    habitaciones (
        id INT auto_increment,
        numero INT unique not null,
        piso INT not null,
        precioNoche DECIMAL(8, 2) not null Check (precioNoche > 0),
        -- key n rst
        Primary key (id)
    );

create table
    reservas (
        idCliente INT not null,
        idHabitacion INT not null,
        fechaEntrada DATE not null Default (CURRENT_DATE),
        noches INT not null Default 1 Check (noches > 0),
        -- key n rst
        Primary key (idCliente, idHabitacion, fechaEntrada),
        Foreign key (idCliente) references clientes (id) On delete cascade On update cascade,
        Foreign key (idHabitacion) references habitaciones (id) On delete cascade On update cascade
    );