-- ============================================================================
-- ESQUEMA RELACIONAL NORMALIZADO (3FN): CONTENIDO MODULAR POR CURSO - INFOP
-- Compatible con PostgreSQL, MySQL 8+ y SQLite
-- ============================================================================

CREATE TABLE cursos (
    curso_id INT PRIMARY KEY,
    codigo_calificacion VARCHAR(25) NOT NULL UNIQUE,
    nombre_ocupacion VARCHAR(150) NOT NULL,
    sector VARCHAR(100),
    grupo_primario VARCHAR(100),
    horas_practica_productiva DECIMAL(6,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE modulos (
    modulo_id INT PRIMARY KEY,
    curso_id INT NOT NULL,
    codigo_modulo VARCHAR(15) NOT NULL,
    titulo_modulo VARCHAR(255) NOT NULL,
    orden_secuencia INT NOT NULL,
    CONSTRAINT fk_modulo_curso FOREIGN KEY (curso_id)
        REFERENCES cursos(curso_id) ON DELETE CASCADE
);

CREATE TABLE subtemas_modulares (
    subtema_id INT PRIMARY KEY,
    modulo_id INT NOT NULL,
    descripcion_contenido TEXT NOT NULL,
    horas DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    orden_item INT NOT NULL,
    CONSTRAINT fk_subtema_modulo FOREIGN KEY (modulo_id)
        REFERENCES modulos(modulo_id) ON DELETE CASCADE
);

-- Vista consolidada con cálculo automático de horas por módulo y total general
CREATE VIEW vw_resumen_contenido_modular AS
SELECT
    c.codigo_calificacion,
    c.nombre_ocupacion,
    m.codigo_modulo,
    m.titulo_modulo,
    COALESCE(SUM(s.horas), 0) AS total_horas_modulo,
    c.horas_practica_productiva
FROM cursos c
LEFT JOIN modulos m ON m.curso_id = c.curso_id
LEFT JOIN subtemas_modulares s ON s.modulo_id = m.modulo_id
GROUP BY
    c.codigo_calificacion,
    c.nombre_ocupacion,
    m.codigo_modulo,
    m.titulo_modulo,
    m.orden_secuencia,
    c.horas_practica_productiva
ORDER BY m.orden_secuencia;
