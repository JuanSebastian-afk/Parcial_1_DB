# Parcial No. 1 - Sistema de Servicio de Turnos LiMar 

Este repositorio contiene la solución al primer examen parcial de la asignatura **Bases de Datos (750006-C)** de la **Universidad del Valle**. El proyecto demuestra la capacidad para desplegar servicios utilizando **Docker** y la administración de bases de datos relacionales.

---

## Instrucciones de Despliegue

La base de datos se creo usando como motor de bases de datos PostgresSQL v14 y pgAdmin, los cuales se desplegaron a travez de contenedores utilizando docker. Para realizar el despliegue se utilizaron los siguientes comandos en terminal:

### 1. Motor de Base de Datos (PostgreSQL v14)
Ejecución del contenedor PostgresSQL con el usuario `ulimar` y la contraseña `ex4men_db`:
```bash
docker run --name parcial -e POSTGRES_USER=ulimar -e POSTGRES_PASSWORD=ex4men -p 5432:5432 -d postgres:14
```


### 1. Administrador (pgAdmin v14)
Ejecución del contenedor PostgresSQL con el email `usuario@servilimar.com` y la contraseña `limar#123`:
```bash
docker run --name pgadmin_limar -e "PGADMIN_DEFAULT_EMAIL=usuario@servilimar.com" -e "PGADMIN_DEFAULT_PASSWORD=limar#123" -p 5050:80 -d dpage/pgadmin4
```
---

## Resumen del trabajo realizado 

Una vez los contenedores estuvieron en ejecución, se realizaron los siguientes pasos:

1. Conexión: Se accedió a localhost:5050 para configurar la conexión al servidor de PostgreSQL.
2. Base de Datos: Se creó la base de datos servilimar.
3. Modelo de Datos (DDL): Se definieron las tablas (usuario, empleado, servicio, turno, ciudad, notificacion y medio_contacto) siguiendo los requerimientos del sistema.
4. Carga de Datos (DML): Se insertaron 10 registros en cada tabla de la base de datos.

Podrá encontrar los scripts SQL con el código DDL y DML en los archivos de este repositorio. Y el video con la realización de la base de datos en el enlace: https://drive.google.com/file/d/1IYavilya_xbUBUWr7D8J7SM45IPsZsbf/view?usp=sharing
