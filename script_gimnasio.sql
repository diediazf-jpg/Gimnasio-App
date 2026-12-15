-- =====================================================================
--  Script de base de datos - Gimnasio (MySQL 8)
--  Ejecutar completo antes de iniciar la aplicación.
-- =====================================================================
DROP DATABASE IF EXISTS gimnasio_db;
CREATE DATABASE gimnasio_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gimnasio_db;

-- Tabla de dominio: tipos de membresía (evita repetir textos y garantiza integridad)
CREATE TABLE tipo_membresia (
    codigo      VARCHAR(15)  NOT NULL,
    descripcion VARCHAR(60)  NOT NULL,
    CONSTRAINT pk_tipo_membresia PRIMARY KEY (codigo)
);

CREATE TABLE entrenador (
    id_entrenador INT          NOT NULL AUTO_INCREMENT,
    rut           VARCHAR(12)  NOT NULL,
    nombre        VARCHAR(40)  NOT NULL,
    apellido      VARCHAR(40)  NOT NULL,
    email         VARCHAR(80)  NOT NULL,
    telefono      VARCHAR(13)  NOT NULL,
    especialidad  VARCHAR(50)  NOT NULL,
    CONSTRAINT pk_entrenador PRIMARY KEY (id_entrenador),
    CONSTRAINT uq_entrenador_rut UNIQUE (rut)
);

CREATE TABLE socio (
    id_socio          INT          NOT NULL AUTO_INCREMENT,
    rut               VARCHAR(12)  NOT NULL,
    nombre            VARCHAR(40)  NOT NULL,
    apellido          VARCHAR(40)  NOT NULL,
    email             VARCHAR(80)  NOT NULL,
    telefono          VARCHAR(13)  NOT NULL,
    fecha_inscripcion DATE         NOT NULL,
    activo            TINYINT(1)   NOT NULL DEFAULT 1,
    tipo_membresia    VARCHAR(15)  NOT NULL,
    id_entrenador     INT          NOT NULL,
    CONSTRAINT pk_socio PRIMARY KEY (id_socio),
    CONSTRAINT uq_socio_rut UNIQUE (rut),
    CONSTRAINT fk_socio_tipo FOREIGN KEY (tipo_membresia) REFERENCES tipo_membresia (codigo),
    CONSTRAINT fk_socio_entrenador FOREIGN KEY (id_entrenador) REFERENCES entrenador (id_entrenador)
);

-- ------------------------------ datos de ejemplo ------------------------------
INSERT INTO tipo_membresia (codigo, descripcion) VALUES
    ('MENSUAL',    'Plan mensual - cuota base'),
    ('ANUAL',      'Plan anual - 20% de descuento'),
    ('ESTUDIANTE', 'Plan estudiante - 40% de descuento');

INSERT INTO entrenador (rut, nombre, apellido, email, telefono, especialidad) VALUES
    ('12345678-5', 'Camila',  'Rojas',   'camila.rojas@gimnasio.cl',   '+56911112222', 'Musculación'),
    ('15234567-4', 'Matías',  'Soto',    'matias.soto@gimnasio.cl',    '+56933334444', 'Crossfit'),
    ('16789012-1', 'Valentina','Muñoz',  'valentina.munoz@gimnasio.cl','+56955556666', 'Yoga y movilidad');

INSERT INTO socio (rut, nombre, apellido, email, telefono, fecha_inscripcion, activo, tipo_membresia, id_entrenador) VALUES
    ('17456321-7', 'Javier',   'Pérez',    'javier.perez@correo.cl',   '+56971230001', '2026-01-10', 1, 'MENSUAL',    1),
    ('18234109-6', 'Daniela',  'Fuentes',  'daniela.fuentes@correo.cl','+56971230002', '2026-02-03', 1, 'ANUAL',      2),
    ('19012345-6', 'Sebastián','Araya',    'sebastian.araya@correo.cl','+56971230003', '2026-03-15', 1, 'ESTUDIANTE', 3),
    ('20123456-5', 'Francisca','Vargas',   'francisca.vargas@correo.cl','+56971230004','2026-04-21', 0, 'MENSUAL',    1),
    ('21345678-4', 'Nicolás',  'Castro',   'nicolas.castro@correo.cl', '+56971230005', '2026-06-05', 1, 'ESTUDIANTE', 2),
    ('11222333-9', 'Paula',    'Navarro',  'paula.navarro@correo.cl',  '+56971230006', '2026-09-12', 1, 'ANUAL',      3);
