-- ============================================================================
-- Proyecto: Base de Datos de Empleados (Normalizada en 3FN)
-- Motor: MySQL 8.0+
-- Archivo: schema.sql (DDL - Definición de estructura y restricciones)
-- ============================================================================

-- 1. Creación y selección de la base de datos con soporte completo UTF-8
CREATE DATABASE IF NOT EXISTS gestion_empleados
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE gestion_empleados;

-- 2. Tabla Padre: Departamentos
-- Almacena el catálogo único de departamentos para eliminar redundancia
-- y dependencias transitivas en la tabla de empleados.
CREATE TABLE IF NOT EXISTS Departamentos (
    ID_Departamento     INT AUTO_INCREMENT,
    Codigo_Departamento VARCHAR(10)  NOT NULL,
    Nombre_Departamento VARCHAR(100) NOT NULL,
    Ubicacion           VARCHAR(100) NOT NULL,
    CONSTRAINT pk_departamentos PRIMARY KEY (ID_Departamento),
    CONSTRAINT uq_departamentos_codigo UNIQUE (Codigo_Departamento),
    CONSTRAINT uq_departamentos_nombre UNIQUE (Nombre_Departamento)
) ENGINE=InnoDB;

-- 3. Tabla Hija: Empleados
-- Almacena la información propia de cada empleado vinculada mediante FK
-- al departamento correspondiente.
CREATE TABLE IF NOT EXISTS Empleados (
    ID_Empleado     INT AUTO_INCREMENT,
    Nombre_Empleado VARCHAR(120)  NOT NULL,
    Cargo           VARCHAR(100)  NOT NULL,
    Salario         DECIMAL(12,2) NOT NULL,
    ID_Departamento INT           NOT NULL,
    CONSTRAINT pk_empleados PRIMARY KEY (ID_Empleado),
    CONSTRAINT chk_empleados_salario_positivo CHECK (Salario > 0),
    CONSTRAINT fk_empleados_departamentos
        FOREIGN KEY (ID_Departamento)
        REFERENCES Departamentos (ID_Departamento)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Índice sobre la clave foránea para optimizar consultas JOIN y filtros
CREATE INDEX idx_empleados_departamento
    ON Empleados (ID_Departamento);