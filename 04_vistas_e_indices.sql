CREATE OR REPLACE VIEW v_control_cuotas_jugadores AS
SELECT
    c.id_cuota,
    j.dni AS dni_jugador,
    p.nombre || ' ' || p.apellidos AS nombre_jugador,
    e.id_equipo,
    e.categoria AS categoria_equipo,
    cl.nombre AS seccion_club,
    c.mes,
    c."año",
    c.importe,
    c.pagada,
    CASE
        WHEN c.pagada = TRUE THEN 'Abonada'
        ELSE 'Pendiente de cobro'
    END AS estado_recibo,
    c.fecha_pago,
    COALESCE(j.tutor_legal, p.nombre || ' ' || p.apellidos) AS responsable_pago
FROM cuota c
JOIN jugador j  ON c.dni_jugador = j.dni
JOIN persona p  ON j.dni = p.dni
JOIN equipo e   ON j.id_equipo = e.id_equipo
JOIN club cl    ON e.id_club = cl.id_club;
SELECT
    id_cuota,
    nombre_jugador,
    categoria_equipo,
    seccion_club,
    mes,
    "año",
    importe,
    estado_recibo,
    responsable_pago
FROM v_control_cuotas_jugadores
WHERE pagada = FALSE
  AND "año" = 2024
ORDER BY importe DESC, mes ASC
LIMIT 15;

CREATE OR REPLACE VIEW v_directorio_publico_tecnicos AS
SELECT
    p.nombre || ' ' || p.apellidos AS nombre_entrenador,
    ent.titulacion AS titulacion_deportiva,
    eq.categoria AS categoria_equipo,
    et.rol AS rol_tecnico
FROM entrenador ent
JOIN persona p  ON ent.dni = p.dni
JOIN entrena et ON ent.dni = et.dni_entrenador
JOIN equipo eq  ON et.id_equipo = eq.id_equipo;
SELECT 
    nombre_entrenador,
    titulacion_deportiva,
    categoria_equipo,
    rol_tecnico
FROM v_directorio_publico_tecnicos
WHERE rol_tecnico IN ('Primer Entrenador', 'Manager', 'Mister')
ORDER BY categoria_equipo ASC, nombre_entrenador ASC
LIMIT 15;

CREATE INDEX IF NOT EXISTS idx_cuota_dni_jugador
ON cuota (dni_jugador);

SELECT
    tablename AS tabla,
    indexname AS nombre_indice,
    indexdef  AS definicion_sql
FROM pg_indexes
WHERE tablename = 'cuota';
SELECT
    id_cuota,
    dni_jugador,
    mes,
    "año",
    importe,
    pagada,
    deuda_jugador(dni_jugador) AS deuda_total_jugador
FROM cuota
WHERE dni_jugador = '10000001S';
