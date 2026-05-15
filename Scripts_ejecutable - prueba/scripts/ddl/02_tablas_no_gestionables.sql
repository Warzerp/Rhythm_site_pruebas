-- =========================================
-- SCRIPT 02: TABLAS NO GESTIONABLES
-- =========================================

-- =========================================
-- TABLA ROL_CUENTAS
-- =========================================

CREATE TABLE rol_cuentas (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(50)
);

-- =========================================
-- TABLA CLASIFICACIONES
-- =========================================

CREATE TABLE clasificaciones (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(50)
);

-- =========================================
-- TABLA PAISES
-- =========================================

CREATE TABLE paises (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

-- =========================================
-- TABLA DEPARTAMENTOS
-- =========================================

CREATE TABLE departamentos (
    departamento_id     SERIAL PRIMARY KEY,
    nombre_departamento VARCHAR(100)
);

-- =========================================
-- TABLA MUNICIPIO
-- =========================================

CREATE TABLE municipio (
    municipio_id     SERIAL PRIMARY KEY,
    nombre_municipio VARCHAR(100)
);

-- =========================================
-- TABLA CIUDAD
-- =========================================

CREATE TABLE ciudad (
    ciudad_id     SERIAL PRIMARY KEY,
    ciudad_nombre VARCHAR(100)
);

-- =========================================
-- TABLA TIPO_EVENTO
-- =========================================

CREATE TABLE tipo_evento (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

-- =========================================
-- TABLA TIPO_TICKETS
-- =========================================

CREATE TABLE tipo_tickets (
    id   SERIAL PRIMARY KEY,
    tipo VARCHAR(50)
);

-- =========================================
-- TABLA GENEROS
-- =========================================

CREATE TABLE generos (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

-- =========================================
-- TABLA TIPOS_ARTISTA
-- =========================================

CREATE TABLE tipos_artista (
    id     SERIAL PRIMARY KEY,
    nombre VARCHAR(100)
);

-- =========================================
-- TABLA ASIENTOS
-- =========================================

CREATE TABLE asientos (
    id      SERIAL PRIMARY KEY,
    asiento VARCHAR(20)
);

-- =========================================
-- INSERTS: DATOS NO GESTIONABLES
-- =========================================

INSERT INTO rol_cuentas (nombre) VALUES
    ('usuario'),
    ('Organizador'),
    ('artista'),
    ('venues');

INSERT INTO clasificaciones (nombre) VALUES
    ('usuario'),
    ('Organizador'),
    ('artista'),
    ('venues');

INSERT INTO tipo_tickets (tipo) VALUES
    ('Basico'),
    ('Plus'),
    ('VIP');
