Create database hotel_db;

use hotel_db;

create table clientes (
    id INT auto_increment,
    pasaporte varchar (9) unique not null,
    nombre varchar (50) not null,
    
    -- key n rst
    Primary key (id)

)