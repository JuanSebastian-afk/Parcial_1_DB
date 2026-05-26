--Instrucciones DML

INSERT INTO ciudad (nombre_city, codigo_postal) VALUES
('Cali', '760001'),
('Bogotá', '110111'),
('Medellín', '050001'),
('Palmira', '763022'),
('Buenaventura', '761001'),
('Buga', '763041'),
('Tuluá', '763021'),
('Cartago', '762021'),
('Jamundí', '764001'),
('Yumbo', '760501');

INSERT INTO usuario (nombre, apellido, tipo_usuario, condiciones, ciudad_id, codigo_postal) VALUES
('Juan', 'Pérez', 'Cliente', 'Ninguna', 1, '760001'),
('María', 'García', 'Cliente', 'Embarazo', 2, '110111'),
('Carlos', 'López', 'Empleado', 'Ninguna', 1, '760001'),
('Ana', 'Martínez', 'Cliente', 'Adulto Mayor', 3, '050001'),
('Luis', 'Rodríguez', 'Proveedor', 'Ninguna', 4, '763022'),
('Elena', 'Sánchez', 'Cliente', 'Silla de ruedas', 1, '760001'),
('Diego', 'Gómez', 'Empleado', 'Ninguna', 5, '761001'),
('Paula', 'Torres', 'Cliente', 'Ninguna', 6, '763041'),
('Jorge', 'Ramírez', 'Cliente', 'Adulto Mayor', 7, '763021'),
('Lucía', 'Fernández', 'Empleado', 'Ninguna', 8, '762021');

INSERT INTO servicio (nombre, descripcion, estado) VALUES
('Despacho', 'Salida de mercancía del almacén', 'Activo'),
('Entrega', 'Entrega de artículos a clientes', 'Activo'),
('Recepción', 'Entrada de nuevos artículos', 'Activo'),
('Atención al Cliente', 'Resolución de dudas y quejas', 'Activo'),
('Consultoría', 'Asesoría especializada', 'Activo'),
('Devoluciones', 'Trámite de retorno de productos', 'Activo'),
('Soporte Técnico', 'Reparación y revisión', 'Activo'),
('Caja', 'Pagos y facturación', 'Activo'),
('Reclamaciones', 'Gestión de garantías', 'Activo'),
('Información', 'Punto de guía al usuario', 'Activo');

INSERT INTO empleado (usuario_id, cargos, departamentos) VALUES
(1, 'Coordinador', 'Logística'),
(2, 'Analista', 'Atención al Cliente'),
(3, 'Técnico', 'Operaciones'),
(4, 'Asesor', 'Consultoría'),
(5, 'Cajero', 'Finanzas'),
(6, 'Supervisor', 'Logística'),
(7, 'Auxiliar', 'Almacén'),
(8, 'Especialista', 'Soporte'),
(9, 'Recepcionista', 'Administración'),
(10, 'Gerente de Turno', 'Operaciones');

INSERT INTO medio_contacto (descripcion) VALUES
('Correo electrónico'),
('Teléfono (Llamada)'),
('SMS'),
('WhatsApp'),
('Notificación Push'),
('Presencial'),
('Mensajería Física'),
('Telegram'),
('Fax'),
('Punto de Información');

INSERT INTO notificacion (usuario_id, medio_id, mensaje, fecha_envio, estado) VALUES
(1, 1, 'Su turno para Despacho ha sido asignado', '2026-05-20 08:00:00', 'Enviado'),
(2, 3, 'Recordatorio de turno: Atención al cliente', '2026-05-20 08:15:00', 'Leído'),
(4, 2, 'Su consultoría iniciará en 10 minutos', '2026-05-20 08:50:00', 'Enviado'),
(6, 4, 'Por favor acérquese al módulo de entregas', '2026-05-20 09:15:00', 'Fallido'),
(8, 1, 'Confirmación de cita para mañana', '2026-05-21 16:00:00', 'Pendiente'),
(9, 5, 'Turno cancelado por el sistema', '2026-05-21 10:00:00', 'Enviado'),
(1, 3, 'Gracias por usar Servicios LiMar', '2026-05-20 09:00:00', 'Enviado'),
(3, 1, 'Nueva política de seguridad para empleados', '2026-05-19 14:00:00', 'Leído'),
(5, 6, 'Entrega de documentos en recepción', '2026-05-20 11:30:00', 'Enviado'),
(7, 4, 'Su clave de acceso ha sido actualizada', '2026-05-22 07:00:00', 'Pendiente');

INSERT INTO turno (usuario_id, servicio_id, empleado_id, fecha, hora_inicio, hora_fin, estado) VALUES
(1, 1, 1, '2026-05-20', '08:00:00', '08:30:00', 'Completado'),
(2, 2, 6, '2026-05-20', '08:15:00', '08:45:00', 'Completado'),
(3, 4, 4, '2026-05-20', '09:00:00', '09:30:00', 'Atendido'),
(4, 8, 5, '2026-05-20', '09:30:00', '10:00:00', 'Atendido'),
(5, 3, 7, '2026-05-21', '10:00:00', '10:45:00', 'Asignado'),
(6, 5, 4, '2026-05-21', '11:00:00', '12:00:00', 'Asignado'),
(7, 7, 8, '2026-05-21', '14:00:00', '15:00:00', 'Asignado'),
(8, 10, 9, '2026-05-22', '08:00:00', '08:20:00', 'Asignado'),
(9, 6, 3, '2026-05-22', '09:00:00', NULL, 'En proceso'),
(10, 9, 2, '2026-05-22', '10:00:00', NULL, 'En espera');
