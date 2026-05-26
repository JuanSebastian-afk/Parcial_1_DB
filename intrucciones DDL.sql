-- Instrucciones DDL

CREATE TABLE servicio (
    servicio_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    estado VARCHAR(50) NOT NULL
);

CREATE TABLE ciudad (
    ciudad_id SERIAL PRIMARY KEY,
    nombre_city VARCHAR(100) NOT NULL,
    codigo_postal VARCHAR(20)
);

CREATE TABLE medio_contacto (
    medio_id SERIAL PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL
);

CREATE TABLE usuario (
    usuario_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    tipo_usuario VARCHAR(50),
    condiciones VARCHAR(255), 
    ciudad_id INTEGER REFERENCES ciudad(ciudad_id),
    codigo_postal VARCHAR(20)
);

CREATE TABLE empleado (
    empleado_id SERIAL PRIMARY KEY,
    usuario_id INTEGER NOT NULL REFERENCES usuario(usuario_id),
    cargos VARCHAR(100) NOT NULL,
    departamentos VARCHAR(100) NOT NULL
);

CREATE TABLE notificacion (
    notificacion_id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuario(usuario_id),
    medio_id INTEGER REFERENCES medio_contacto(medio_id),
    mensaje TEXT,
    fecha_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(50)
);

CREATE TABLE turno (
    turno_id SERIAL PRIMARY KEY,
    usuario_id INTEGER NOT NULL REFERENCES usuario(usuario_id),
    servicio_id INTEGER NOT NULL REFERENCES servicio(servicio_id),
    empleado_id INTEGER NOT NULL REFERENCES empleado(empleado_id),
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME,
    estado VARCHAR(50) NOT NULL 
);