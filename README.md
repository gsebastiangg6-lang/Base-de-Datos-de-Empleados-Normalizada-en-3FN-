[documentaci_n_del_proyecto.md](https://github.com/user-attachments/files/35712046/documentaci_n_del_proyecto.md)
# Base de Datos de Empleados (Normalizada en 3FN - MySQL)

Diseño e implementación de una base de datos relacional en **MySQL** aplicando las reglas de normalización hasta la **Tercera Forma Normal (3FN)** para gestionar la información de empleados y departamentos de forma íntegra, escalable y libre de redundancias.

## Descripción del Reto

El objetivo del proyecto es modelar un sistema de gestión de personal que almacene la identificación, el nombre, el cargo, el salario y el departamento de cada empleado, garantizando la integridad referencial y eliminando anomalías de inserción, actualización y eliminación mediante la separación de entidades en `Departamentos` y `Empleados`.

## Estructura del Repositorio

```text
.
├── schema.sql   # DDL: creación de la base de datos, tablas, restricciones e índices
├── data.sql     # DML: carga de datos de prueba (5 departamentos, 10 empleados) y consultas SELECT
└── README.md    # Documentación técnica, proceso de normalización y diagrama E-R
```

## Proceso de Normalización (Paso a Paso)

Partiendo de una tabla plana sin normalizar donde cada fila repite datos del empleado junto con el nombre y ubicación de su departamento, se aplicaron progresivamente las tres primeras formas normales:

### 1. Primera Forma Normal (1FN) — Atomicidad y Clave Primaria
* **Regla:** Cada columna debe contener valores atómicos (indivisibles), sin grupos repetitivos ni listas separadas por comas, y cada registro debe identificarse de manera única.
* **Aplicación:** Todos los atributos (`Nombre_Empleado`, `Cargo`, `Salario`, `Nombre_Departamento`, `Ubicacion`) almacenan un único valor por celda. Se asignó una clave primaria única e indivisible (`ID_Empleado` y `ID_Departamento` con `INT AUTO_INCREMENT`).

### 2. Segunda Forma Normal (2FN) — Dependencia Funcional Completa
* **Regla:** Debe cumplir 1FN y ningún atributo no clave puede depender parcialmente de una clave primaria compuesta.
* **Aplicación:** Al utilizar claves primarias simples (`ID_Empleado` en `Empleados` e `ID_Departamento` en `Departamentos`), todos los atributos no clave dependen de forma completa de la clave primaria de su respectiva tabla, eliminando cualquier posibilidad de dependencias parciales.

### 3. Tercera Forma Normal (3FN) — Eliminación de Dependencias Transitivas
* **Regla:** Debe cumplir 2FN y ningún atributo no clave puede depender transitivamente de la clave primaria a través de otro atributo no clave.
* **Aplicación:** Si `Nombre_Departamento`, `Codigo_Departamento` o `Ubicacion` vivieran dentro de la tabla `Empleados`, dependerían de `ID_Departamento` y no directamente de `ID_Empleado` (`ID_Empleado -> ID_Departamento -> Nombre_Departamento`). Al extraer `Departamentos` en su propia tabla y vincularla mediante la clave foránea `ID_Departamento`:
  * **Sin redundancia de almacenamiento:** El nombre y la ubicación de cada departamento se guardan una sola vez.
  * **Sin anomalías de actualización:** Renombrar un departamento o cambiar su ubicación requiere modificar un solo registro en `Departamentos`.
  * **Sin anomalías de inserción:** Es posible registrar un departamento nuevo aunque todavía no tenga empleados asignados.
  * **Integridad referencial garantizada:** La restricción `ON DELETE RESTRICT` impide borrar un departamento con empleados activos, mientras que `ON UPDATE CASCADE` mantiene sincronizados los identificadores.

## Diagrama Entidad-Relación (E-R)

```mermaid
erDiagram
    DEPARTAMENTOS ||--o{ EMPLEADOS : "pertenece a"

    DEPARTAMENTOS {
        int ID_Departamento PK "Identificador único del departamento"
        varchar Codigo_Departamento UK "Código interno único (ej. DEP-TI)"
        varchar Nombre_Departamento UK "Nombre único del departamento"
        varchar Ubicacion "Sede y piso del departamento"
    }

    EMPLEADOS {
        int ID_Empleado PK "Identificador único del empleado"
        varchar Nombre_Empleado "Nombre completo del empleado"
        varchar Cargo "Rol o puesto desempeñado"
        decimal Salario "Salario mensual mayor a 0 (COP)"
        int ID_Departamento FK "Referencia a Departamentos"
    }
```

**Cardinalidad (`1:N`):** Un departamento puede tener cero, uno o muchos empleados asignados, mientras que cada empleado pertenece obligatoriamente a un único departamento.

## Instrucciones de Ejecución

### Requisitos previos
* MySQL Server 8.0 o superior (necesario para la validación activa de restricciones `CHECK`).
* MySQL Workbench o cliente de línea de comandos (`mysql`).

### Opción 1: Desde la terminal (CLI)

1. Clona el repositorio y entra a la carpeta del proyecto:
   ```bash
   git clone <URL_DE_TU_REPOSITORIO>
   cd <NOMBRE_DE_LA_CARPETA>
   ```
2. Ejecuta el script de estructura (`schema.sql`):
   ```bash
   mysql -u root -p < schema.sql
   ```
3. Ejecuta el script de datos de prueba y consultas de verificación (`data.sql`):
   ```bash
   mysql -u root -p < data.sql
   ```

### Opción 2: Desde MySQL Workbench

1. Abre MySQL Workbench y conéctate a tu instancia local de MySQL.
2. Ve a **File > Open SQL Script**, selecciona `schema.sql` y ejecútalo con el icono del rayo (`Ctrl + Shift + Enter`).
3. Abre `data.sql` de la misma forma y ejecútalo para poblar las tablas y visualizar en los paneles de resultados las 3 consultas `SELECT` de verificación.
