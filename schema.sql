-- Estructura para Supabase (PostgreSQL)

-- 1. Tabla de Especialidades (Cumpliendo 3FN)
CREATE TABLE especialidades (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Tabla de Médicos (Relación con especialidades)
CREATE TABLE medicos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad_id INT REFERENCES especialidades(id),
    licencia VARCHAR(20) UNIQUE NOT NULL
);

-- 3. Tabla de Pacientes (Entidad independiente)
CREATE TABLE pacientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    dni VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20)
);

-- 4. Tabla de Turnos (Relación N:M implícita a través de esta tabla de hechos)
CREATE TABLE turnos (
    id SERIAL PRIMARY KEY,
    paciente_id INT REFERENCES pacientes(id) NOT NULL,
    medico_id INT REFERENCES medicos(id) NOT NULL,
    fecha_turno TIMESTAMP NOT NULL,
    motivo_consulta TEXT,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- CARGA DE DATOS INICIAL (DML)
-- Médicos y Especialidades
INSERT INTO especialidades (nombre) VALUES ('Pediatría'), ('Cardiología'), ('Clínica Médica');
INSERT INTO medicos (nombre, especialidad_id, licencia) VALUES 
('Dr. Arrieta', 1, 'MN-12345'),
('Dra. Sosa', 2, 'MN-67890'),
('Dr. Gómez', 3, 'MN-11223');

-- Pacientes
INSERT INTO pacientes (nombre, dni, email) VALUES 
('Juan Pérez', '30123456', 'juan@mail.com'),
('María García', '35987654', 'maria@mail.com'),
('Pedro López', '40111222', 'pedro@mail.com'),
('Lucía Fernández', '28333444', 'lucia@mail.com'),
('Elena Ruiz', '32555666', 'elena@mail.com');