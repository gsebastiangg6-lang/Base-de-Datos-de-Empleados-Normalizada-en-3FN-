-- ============================================================================
-- Proyecto: Base de Datos de Empleados (Normalizada en 3FN)
-- Motor: MySQL 8.0+
-- Archivo: data.sql (DML - Datos de prueba y consultas de verificación)
-- ============================================================================

USE gestion_empleados;

-- 1. Inserción de departamentos (5 registros)
INSERT INTO Departamentos (Codigo_Departamento, Nombre_Departamento, Ubicacion) VALUES
('DEP-TI',  'Tecnología e Ingeniería', 'Piso 4 - Sede Norte'),
('DEP-RH',  'Recursos Humanos',        'Piso 2 - Sede Principal'),
('DEP-FIN', 'Finanzas y Contabilidad', 'Piso 3 - Sede Principal'),
('DEP-OPE', 'Operaciones y Logística', 'Piso 1 - Centro Logístico'),
('DEP-COM', 'Comercial y Marketing',   'Piso 2 - Sede Norte');

-- 2. Inserción de empleados (10 registros realistas distribuidos en los 5 departamentos)
-- Salarios expresados en pesos colombianos (COP)
INSERT INTO Empleados (Nombre_Empleado, Cargo, Salario, ID_Departamento) VALUES
('Laura Valentina Morales',  'Arquitecta de Datos',             8500000.00, 1),
('Andrés Felipe Ramírez',    'Desarrollador Backend Senior',    7200000.00, 1),
('Camila Andrea Ospina',     'Desarrolladora Full Stack',       5800000.00, 1),
('Diana Carolina Herrera',   'Directora de Talento Humano',     6400000.00, 2),
('Juan Sebastián Castro',    'Analista de Selección',           3600000.00, 2),
('Carlos Eduardo Mendoza',   'Contador General',                6100000.00, 3),
('Paula Andrea Ríos',        'Analista Financiera',             4500000.00, 3),
('Miguel Ángel Torres',      'Coordinador de Operaciones',      5200000.00, 4),
('Sofía Isabel Vargas',      'Especialista en Marketing',       4800000.00, 5),
('Mateo Alejandro Delgado',  'Ejecutivo Comercial',             3900000.00, 5);

-- ============================================================================
-- 3. Consultas SELECT de verificación
-- ============================================================================

-- Consulta 1: Listado completo de empleados con su departamento (INNER JOIN)
SELECT
    e.ID_Empleado,
    e.Nombre_Empleado,
    e.Cargo,
    e.Salario,
    d.Nombre_Departamento
FROM Empleados AS e
INNER JOIN Departamentos AS d
    ON e.ID_Departamento = d.ID_Departamento
ORDER BY d.Nombre_Departamento ASC, e.Salario DESC;

-- Consulta 2: Resumen de personal y nómina agrupado por departamento
SELECT
    d.Codigo_Departamento,
    d.Nombre_Departamento,
    COUNT(e.ID_Empleado)            AS Total_Empleados,
    ROUND(AVG(e.Salario), 2)        AS Salario_Promedio,
    SUM(e.Salario)                  AS Nomina_Total
FROM Departamentos AS d
LEFT JOIN Empleados AS e
    ON d.ID_Departamento = e.ID_Departamento
GROUP BY d.ID_Departamento, d.Codigo_Departamento, d.Nombre_Departamento
ORDER BY Nomina_Total DESC;

-- Consulta 3: Empleados con salario superior al promedio general de la empresa
SELECT
    e.ID_Empleado,
    e.Nombre_Empleado,
    e.Cargo,
    e.Salario,
    d.Nombre_Departamento
FROM Empleados AS e
INNER JOIN Departamentos AS d
    ON e.ID_Departamento = d.ID_Departamento
WHERE e.Salario > (SELECT AVG(Salario) FROM Empleados)
ORDER BY e.Salario DESC;