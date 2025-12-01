CREATE DATABASE barberiaios;
USE barberiaios;

CREATE TABLE barbero (
    barbero_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    imagen VARCHAR(255),
    especialidad VARCHAR(100),
    disponible BOOLEAN
);

CREATE TABLE servicio (
    servicio_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    duracion_min INT
);

CREATE TABLE negocio (
    negocio_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    logo VARCHAR(255),
    horario_apertura VARCHAR(20),
    horario_cierre VARCHAR(20),
    telefono VARCHAR(20)
);

CREATE TABLE cita (
    cita_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_nombre VARCHAR(100),
    telefono VARCHAR(20),
    servicio_id INT,
    fecha DATETIME,
    nota TEXT,
    estado VARCHAR(20),
    barbero_id INT,

    FOREIGN KEY (servicio_id) REFERENCES servicio(servicio_id),
    FOREIGN KEY (barbero_id) REFERENCES barbero(barbero_id)
);

INSERT INTO barbero (nombre, apellido, imagen, especialidad, disponible) VALUES
('Carlos', 'Ramírez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Corte clásico', TRUE),
('Luis', 'Hernández', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Barba y sombreado', TRUE),
('Miguel', 'Torres', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Corte moderno', FALSE),
('Andrés', 'Pérez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Color y estilo', TRUE),
('Jorge', 'Sánchez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Corte militar', TRUE),
('Raúl', 'Gómez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Deliniados', FALSE),
('Bruno', 'López', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Fade y taper', TRUE),
('Felipe', 'Domínguez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Barba completa', TRUE),
('Nicolás', 'Jiménez', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Corte urbano', FALSE),
('Omar', 'Ruiz', 'https://st.depositphotos.com/1032561/1294/i/450/depositphotos_12940042-stock-photo-casual-man-from-profile-isolated.jpg', 'Corte clásico y barba', TRUE);

INSERT INTO servicio (nombre, precio, duracion_min) VALUES
('Corte clásico', 120.00, 30),
('Corte degradado (Fade)', 150.00, 40),
('Corte infantil', 90.00, 25),
('Arreglo de barba', 100.00, 20),
('Corte + Barba', 200.00, 50),
('Afeitado completo', 120.00, 30),
('Coloración de cabello', 300.00, 60),
('Mascarilla facial', 80.00, 15),
('Peinado especial', 70.00, 15),
('Perfilado de cejas', 50.00, 10);

INSERT INTO negocio (nombre, logo, horario_apertura, horario_cierre, telefono) VALUES
('Barbería El Estilo', 'logo1.png', '09:00', '20:00', '555-1001'),
('Barbería Los Cortes', 'logo2.png', '10:00', '19:00', '555-1002'),
('Barbería Elite', 'logo3.png', '09:30', '21:00', '555-1003'),
('Barbería MasterCut', 'logo4.png', '08:00', '18:00', '555-1004'),
('Barbería Rey León', 'logo5.png', '11:00', '20:00', '555-1005'),
('Barbería Premium', 'logo6.png', '09:00', '22:00', '555-1006'),
('Barbería Don Pepe', 'logo7.png', '07:00', '17:00', '555-1007'),
('Barbería Urbana', 'logo8.png', '10:00', '21:00', '555-1008'),
('Barbería Clásica', 'logo9.png', '09:00', '20:00', '555-1009'),
('Barbería Elegance', 'logo10.png', '08:00', '19:00', '555-1010');

INSERT INTO cita (cliente_nombre, telefono, servicio_id, fecha, nota, estado, barbero_id) VALUES
('Juan Pérez', '555-2001', 1, '2025-01-10 10:00:00', 'Primera vez', 'activa', 1),
('Mario López', '555-2002', 4, '2025-01-10 11:00:00', '', 'completada', 2),
('Roberto Díaz', '555-2003', 5, '2025-01-10 12:30:00', 'Quiere estilo moderno', 'activa', 3),
('Samuel Torres', '555-2004', 2, '2025-01-10 14:00:00', NULL, 'cancelada', 4),
('Erik Mendoza', '555-2005', 3, '2025-01-10 15:00:00', 'Niño inquieto', 'activa', 5),
('Luis Ángel', '555-2006', 8, '2025-01-10 17:00:00', '', 'completada', 6),
('Carlos Ruiz', '555-2007', 7, '2025-01-11 09:00:00', 'Color rojo', 'activa', 7),
('Fernando Mora', '555-2008', 6, '2025-01-11 10:00:00', NULL, 'activa', 8),
('Diego Santos', '555-2009', 9, '2025-01-11 12:00:00', '', 'completada', 9),
('Pablo Hernández', '555-2010', 10, '2025-01-11 13:30:00', 'Solicita cejas definidas', 'activa', 10);

SELECT * FROM cita;