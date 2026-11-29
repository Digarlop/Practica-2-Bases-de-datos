
-- -----------------------------------------------------------------------------
-- BLOQUE 1: FUNCIONES DE AGREGACIÓN, GROUP BY Y HAVING
-- -----------------------------------------------------------------------------

-- [CONSULTA 1]
-- Enunciado: Calcular el total recaudado en cuotas cobradas y la cuota media por categoría de equipo, 
-- mostrando únicamente aquellas categorías que tengan al menos 1 cuota pagada y cuya cuota media sea superior o igual a 20.00 €.
-- Utilidad práctica: Permite a la directiva identificar qué categorías deportivas generan más beneficios.

SELECT 
    e.categoria AS categoria_equipo, -- La categoría del equipo
    COUNT(c.id_cuota) AS total_cuotas_cobradas, -- Número de cuotas pagadas
    AVG(c.importe) AS cuota_media_euros, -- Cuota media por categoría
    SUM(c.importe) AS total_recaudado_euros -- Total recaudado en euros por categoría
FROM equipo e
JOIN jugador j ON e.id_equipo = j.id_equipo
JOIN cuota c ON j.dni = c.dni_jugador
WHERE c.pagada = TRUE
GROUP BY e.categoria -- Agrupamos por categoría de equipo
HAVING AVG(c.importe) >= 20.00 AND COUNT(c.id_cuota) >= 1 -- Dejamos las que tengan un importe mayor o igual a 20 y al menos 1 cuota
ORDER BY total_recaudado_euros DESC; -- Ordenamos de mayor a menor recaudación


-- [CONSULTA 2]
-- Enunciado: Mostrar los equipos que disponen de al menos 50 unidades de material deportivo y tienen tres o más
-- tipos diferentes de material deportivo en su inventario.
-- Utilidad práctica: Facilitar el control y la distribución del material deportivo entre los equipos del club.

SELECT
    e.id_equipo,
    e.categoria AS categoria_equipo,
    COUNT(*) AS registros_material,
    SUM(m.cantidad) AS unidades_totales,
    AVG(m.cantidad) AS cantidad_media,
    MAX(m.cantidad) AS cantidad_maxima,
    MIN(m.cantidad) AS cantidad_minima
FROM equipo e
JOIN material m ON e.id_equipo = m.id_equipo
GROUP BY e.id_equipo, e.categoria
HAVING SUM(m.cantidad) >= 50
    AND COUNT(*) >= 3
ORDER BY unidades_totales DESC;



-- -----------------------------------------------------------------------------
-- BLOQUE 2: MÚLTIPLES TABLAS Y JOIN (INCLUYENDO 3 O MÁS TABLAS)
-- -----------------------------------------------------------------------------

-- [CONSULTA 3] (JOIN con 4 tablas)
-- Enunciado: Generar la planificación semanal de entrenamientos, indicando la categoría del equipo,
-- día de la semana, intervalo horario (inicio y fin) y nombre del campo o instalación asignada.
-- Utilidad práctica: Herramienta muy importante para los coordinadores de instalaciones para evitar solapamientos de 
-- campos y publicar horarios.

SELECT
    e.categoria AS equipo,
    se.dia_semana,
    se.hora_inicio,
    se.hora_fin,
    ca.nombre AS campo_entrenamiento
FROM sesion_entrenamiento se
JOIN equipo e ON se.id_equipo = e.id_equipo
JOIN campo ca ON se.id_campo = ca.id_campo
ORDER BY
    CASE se.dia_semana
        WHEN 'Lunes' THEN 1
        WHEN 'Martes' THEN 2
        WHEN 'Miercoles' THEN 3
        WHEN 'Jueves' THEN 4
        WHEN 'Viernes' THEN 5
        WHEN 'Sabado' THEN 6
        WHEN 'Domingo' THEN 7
        ELSE 8
    END,
    se.hora_inicio;


-- [CONSULTA 4] (LEFT JOIN con 3 tablas)
-- Enunciado: Listar todos los técnicos federados dados de alta en el clubl junto con su titulación académica, 
-- su salario asignado, el equipo en el que trabajan y su rol técnico, incluyendo aquellos entrenadores que
-- actualmente se encuentren sin equipo asignado en plantilla.
-- Utilidad práctica: Permite al director controlar la asignación del personal técnico y detectar entrenadores
-- disponibles para cubrir bajas o crear nuevos equipos.

SELECT 
    p.dni,
    p.nombre || ' ' || p.apellidos AS nombre_entrenador,
    ent.titulacion,
    ent.salario,
    COALESCE(eq.categoria, '<< Sin equipo asignado >>') AS equipo_asignado,
    COALESCE(et.rol, '<< Disponible >>') AS rol_tecnico
FROM entrenador ent
JOIN persona p ON ent.dni = p.dni
LEFT JOIN entrena et ON ent.dni = et.dni_entrenador
LEFT JOIN equipo eq ON et.id_equipo = eq.id_equipo
ORDER BY p.apellidos, p.nombre;


-- -----------------------------------------------------------------------------
-- BLOQUE 3: SUBCONSULTAS (AL MENOS DOS MODALIDADES DISTINTAS)
-- -----------------------------------------------------------------------------

-- [CONSULTA 5] Subconsulta escalar
-- Enunciado: Mostrar los entrenadores cuyo salario supera el salario medio de todos los entrenadores del club.
-- Utilidad práctica: Analizar las diferencias salariales del cuerpo técnico y facilitar la gestión del dinero del club.

SELECT
    p.dni,
    p.nombre,
    p.apellidos,
    ent.titulacion,
    ent.salario,
    (SELECT AVG(salario) FROM entrenador) AS salario_medio,
    ent.salario - (SELECT AVG(salario) FROM entrenador)
        AS diferencia_salarial
FROM entrenador ent
JOIN persona p ON ent.dni = p.dni
WHERE ent.salario > (SELECT AVG(salario) FROM entrenador)
ORDER BY ent.salario DESC;


-- [CONSULTA 6] Subconsulta columna con IN
-- Enunciado: Mostrar los entrenadores de los equipos que tienen al menos tres jugadores distintos con
-- cuotas pendientes de pago.
-- Utilidad práctica: Identificar a los responsables deportivos de los equipos con problemas de morosidad.

SELECT
    p.dni,
    p.nombre,
    p.apellidos,
    ent.titulacion,
    et.rol,
    e.categoria AS equipo
FROM entrenador ent
JOIN persona p ON ent.dni = p.dni
JOIN entrena et ON ent.dni = et.dni_entrenador
JOIN equipo e ON et.id_equipo = e.id_equipo
WHERE e.id_equipo IN (
    SELECT j.id_equipo
    FROM jugador j
    JOIN cuota c ON j.dni = c.dni_jugador
    WHERE c.pagada = FALSE
    GROUP BY j.id_equipo
    HAVING COUNT(DISTINCT j.dni) >= 3
)
ORDER BY e.categoria, p.apellidos, p.nombre;


-- [CONSULTA 7] Subconsulta tabla en FROM
-- Enunciado: Generar un informe económico por equipo, mostrando aquellos cuyo porcentaje de recaudación
-- sea inferior al 80%.
-- Utilidad práctica: Detectar los equipos con problemas de recaudación y conocer cuál es su deuda pendiente.

SELECT
    e.id_equipo,
    e.categoria,
    resumen.total_cuotas,
    resumen.cuotas_pagadas,
    resumen.importe_total,
    resumen.importe_recaudado,
    resumen.importe_total - resumen.importe_recaudado
        AS deuda_pendiente,
    ROUND(
        100.0 * resumen.importe_recaudado /
        NULLIF(resumen.importe_total, 0), 2
    ) AS porcentaje_recaudacion
FROM (
    SELECT
        j.id_equipo,
        COUNT(c.id_cuota) AS total_cuotas,
        COUNT(CASE
            WHEN c.pagada = TRUE THEN 1
        END) AS cuotas_pagadas,
        SUM(c.importe) AS importe_total,
        SUM(CASE
            WHEN c.pagada = TRUE THEN c.importe
            ELSE 0
        END) AS importe_recaudado
    FROM jugador j
    JOIN cuota c ON j.dni = c.dni_jugador
    GROUP BY j.id_equipo
) AS resumen
JOIN equipo e ON resumen.id_equipo = e.id_equipo
WHERE resumen.importe_recaudado <
      resumen.importe_total * 0.80
ORDER BY porcentaje_recaudacion ASC;


-- -----------------------------------------------------------------------------
-- BLOQUE 4: OPERACIONES DE CONJUNTOS (UNION, UNION ALL, INTERSECT O EXCEPT)
-- -----------------------------------------------------------------------------

-- [CONSULTA 8] (Operación de conjuntos: EXCEPT)
-- Enunciado: Obtener el DNI, nombre y apellidos de aquellas personas dadas de alta como socios que NO participan 
-- como jugadores, ni como entrenadores, ni como directivos.
-- Utilidad práctica: Dirigir comunicaciones, reuniones o campañas de abonos a los socios puramente aficionados.

SELECT 
    p.dni,
    p.nombre,
    p.apellidos
FROM socio s
JOIN persona p ON s.dni = p.dni
EXCEPT
(
    SELECT p.dni, p.nombre, p.apellidos FROM jugador j JOIN persona p ON j.dni = p.dni
    UNION
    SELECT p.dni, p.nombre, p.apellidos FROM entrenador ent JOIN persona p ON ent.dni = p.dni
    UNION
    SELECT p.dni, p.nombre, p.apellidos FROM directivo d JOIN persona p ON d.dni = p.dni
)
ORDER BY apellidos, nombre;


-- [CONSULTA 9] (Operación de conjuntos: UNION ALL)
-- Enunciado: Generar un listado contable consolidado de todo el dinero del club, unificando en un único informe
--  a entrenadores y miembros de la directiva con sueldo, indicando su departamento, función concreta y coste mensual.
-- Utilidad práctica: Permite calcular la nómina total mensual.

SELECT 
    p.dni,
    p.nombre || ' ' || p.apellidos AS persona,
    'Cuerpo Técnico' AS departamento,
    ent.titulacion AS funcion_o_cargo,
    ent.salario AS salario_mensual
FROM entrenador ent
JOIN persona p ON ent.dni = p.dni
WHERE ent.salario > 0

UNION ALL

SELECT 
    p.dni,
    p.nombre || ' ' || p.apellidos AS persona,
    'Junta Directiva' AS departamento,
    dir.cargo AS funcion_o_cargo,
    dir.salario AS salario_mensual
FROM directivo dir
JOIN persona p ON dir.dni = p.dni
WHERE dir.salario > 0
ORDER BY salario_mensual DESC, persona ASC;


-- -----------------------------------------------------------------------------
-- BLOQUE 5: CASE O EXPRESIONES CONDICIONALES
-- -----------------------------------------------------------------------------

-- [CONSULTA 10]
-- Enunciado: Emitir un informe de morosidad y protocolo de contacto de cuotas, determinando:
-- 1) Vía de notificación: si el jugador es menor de 18 años notificar al tutor legal, si es mayor notificar 
-- directamente al jugador.
-- 2) Estado del recibo: 'Pagada', 'Pendiente de cobro' o 'En proceso'.
-- 3) Semáforo de riesgo financiero: 'Urgente' (recibo impagado de importe elevado > 25 €), 'Alerta leve'
-- (impagado <= 25 €) o 'Al día' (abonado).
-- Utilidad práctica: Automatización de los cobros respetando la normativa de protección de menores
-- en las comunicaciones.

SELECT 
    c.id_cuota,
    p.nombre || ' ' || p.apellidos AS jugador,
    j.fecha_nacimiento,
    CASE
        WHEN c.pagada = TRUE
            THEN 'No requiere notificación'
        WHEN j.fecha_nacimiento > CURRENT_DATE - INTERVAL '18 years'
            THEN 'Notificar al tutor: ' 
                || COALESCE(j.tutor_legal, 'Sin tutor registrado')
        ELSE 'Notificar al jugador'
    END AS via_notificacion,
    c.mes,
    c."año",
    c.importe,
    CASE 
        WHEN c.pagada = TRUE THEN 'Abonada'
        WHEN c.pagada = FALSE AND c.fecha_pago IS NULL THEN 'Pendiente'
        ELSE 'En revisión'
    END AS estado_cuota,
    CASE 
        WHEN c.pagada = FALSE AND c.importe > 25.00 THEN 'ROJO (Prioridad Alta - Cuota elevada)'
        WHEN c.pagada = FALSE THEN 'AMARILLO (Prioridad Media)'
        ELSE 'VERDE (Sin incidencias)'
    END AS semaforo_cobro
FROM cuota c
JOIN jugador j ON c.dni_jugador = j.dni
JOIN persona p ON j.dni = p.dni
ORDER BY c.pagada ASC, c.importe DESC;
