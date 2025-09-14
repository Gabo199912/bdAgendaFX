create table tipocontacto
(
    id_tipo     int auto_increment
        primary key,
    descripcion varchar(50) not null
);

create table contacto
(
    id_contacto int auto_increment
        primary key,
    nombre      varchar(50)  not null,
    telefono    varchar(20)  null,
    email       varchar(100) null,
    id_tipo     int          null,
    constraint contacto_ibfk_1
        foreign key (id_tipo) references tipocontacto (id_tipo)
            on update cascade on delete set null
);

create index id_tipo
    on contacto (id_tipo);

create table usuario
(
    id_usuario     int auto_increment
        primary key,
    nombre         varchar(50)                        not null,
    email          varchar(100)                       not null,
    fecha_creacion datetime default CURRENT_TIMESTAMP null,
    contrasenia    text                               null,
    salt           text                               null,
    constraint email
        unique (email)
);

create definer = root@localhost trigger verificarUsuario
    before insert
    on usuario
    for each row
BEGIN
    IF  (SELECT nombre FROM usuario where nombre = NEW.nombre) = NEW.nombre THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'EL USUARIO YA EXISTE';
    end if;
END;


