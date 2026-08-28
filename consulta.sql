-- ============================================================
-- ESTRUCTURA DE TABLAS (PostgreSQL)
-- ============================================================

CREATE TABLE dias (
    id_dia SERIAL PRIMARY KEY,
    fecha DATE NOT NULL,
    dia_semana VARCHAR(20) NOT NULL
);

CREATE TABLE actividad (
    id_actividad SERIAL PRIMARY KEY,
    hora TIME NOT NULL,
    nombre_actividad VARCHAR(150) NOT NULL,
    realizado BOOLEAN NOT NULL DEFAULT FALSE,
    id_dia INTEGER NOT NULL REFERENCES dias(id_dia)
);

CREATE TABLE productividad (
    id_productividad SERIAL PRIMARY KEY,
    es_productivo VARCHAR(20) NOT NULL,
    comentario_productividad TEXT,
    id_actividad INTEGER NOT NULL REFERENCES actividad(id_actividad),
    id_dia INTEGER NOT NULL REFERENCES dias(id_dia)
);

CREATE TABLE peso (
    id_peso SERIAL PRIMARY KEY,
    valor_peso INTEGER NOT NULL CHECK (valor_peso BETWEEN 1 AND 10),
    comentario_peso TEXT,
    id_actividad INTEGER NOT NULL REFERENCES actividad(id_actividad),
    id_dia INTEGER NOT NULL REFERENCES dias(id_dia)
);

CREATE VIEW horario_completo AS
SELECT
    d.id_dia, d.fecha, d.dia_semana,
    a.id_actividad, a.hora, a.nombre_actividad, a.realizado,
    p.es_productivo, p.comentario_productividad,
    w.valor_peso, w.comentario_peso
FROM actividad a
JOIN dias d ON d.id_dia = a.id_dia
LEFT JOIN productividad p ON p.id_actividad = a.id_actividad
LEFT JOIN peso w ON w.id_actividad = a.id_actividad;


-- ============================================================
-- 1) REGISTRO DE DATOS (INSERT)
-- Corresponde al formulario "1. Registrar día" de index.html
-- Variables del formulario: fecha, dia_semana
-- ============================================================

INSERT INTO dias (fecha, dia_semana)
VALUES ('2026-08-12', 'MIERCOLES')
RETURNING id_dia;


-- Corresponde al formulario "2. Registrar actividad" de index.html
-- Variables del formulario: id_dia, hora, nombre_actividad, realizado
INSERT INTO actividad (hora, nombre_actividad, realizado, id_dia)
VALUES ('14:00', 'Trabajo', TRUE, 1)
RETURNING id_actividad;

-- Variables del formulario: es_productivo, comentario_productividad
-- (usa el id_actividad devuelto por el INSERT anterior)
INSERT INTO productividad (es_productivo, comentario_productividad, id_actividad, id_dia)
VALUES ('Productivo', 'Genera ingresos y experiencia laboral', 1, 1);

-- Variables del formulario: valor_peso, comentario_peso
-- (usa el mismo id_actividad)
INSERT INTO peso (valor_peso, comentario_peso, id_actividad, id_dia)
VALUES (7, 'Bloque de trabajo estandar', 1, 1);


-- ============================================================
-- 2) CONSULTAS O FILTROS REQUERIDOS (SELECT)
-- Corresponde al formulario "3. Consultar registros" de index.html
-- ============================================================

-- Buscar por ID de día (variable del formulario: buscar_id_dia)
SELECT * FROM horario_completo
WHERE id_dia = 1
ORDER BY hora;

-- Filtrar por fecha exacta (variable del formulario: buscar_fecha)
SELECT * FROM horario_completo
WHERE fecha = '2026-08-12'
ORDER BY hora;