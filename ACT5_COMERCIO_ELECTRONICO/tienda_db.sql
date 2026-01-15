Create database tienda_db;

use tienda_db;

create table
    clientes (
        id INT auto_increment,
        email varchar(100) unique not null,
        nombre varchar(50) not null,
        fechaAlta Date not null Default (CURRENT_DATE),
        -- key n rst
        Primary key (id)
    );

create table
    direcciones (
        id Int auto_increment,
        idCliente Int not null,
        calle varchar(100) not null,
        ciudad varchar(50) not null,
        cp Int not null,
        -- key n rst
        Primary key (id),
        Foreign key (idCliente) references clientes (id) On delete cascade On update cascade
    );

create table
    productos (
        id Int auto_increment,
        nombre varchar(100) not null,
        precio DECIMAL(10, 2) not null Check (precio > 0),
        stock INT not null Default 0 Check (stock >= 0),
        -- key n rst
        Primary key (id)
    );

create table
    pedidos (
        id INT auto_increment,
        idCliente Int not null,
        idDireccion INT not null,
        fechaPedido Date not null Default (CURRENT_DATE),
        estado varchar(50) not null Check (
            estado in ('PENDIENTE', 'ENVIADO', 'ENTREGADO', 'CANCELADO')
        ),
        -- key n rst
        Primary key (id),
        Foreign key (idCliente) references clientes (id) On delete cascade On update cascade,
        Foreign key (idDireccion) references direcciones (id) On delete restrict
    );

create table
    lineaPedido (
        idPedido Int not null,
        idProducto INT not null,
        cantidad INT not null Check (cantidad > 0),
        precioUnitario DECIMAL(10, 2) not null Check (precioUnitario > 0),
        -- key n rst
        Primary key (idPedido, idProducto),
        Foreign key (idPedido) references pedidos (id) On delete cascade On update cascade,
        Foreign key (idProducto) references productos (id) On delete restrict
    );