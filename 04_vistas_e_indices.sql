-- =============================================================================
-- TRABAJO PRÁCTICO 2 - FASE 4: BUENAS PRÁCTICAS Y CARGA DE DATOS
-- APARTADOS 4.2 (VISTAS) Y 4.3 (ÍNDICES)
-- Base de Datos: G1T2_Tarea2 (C.F. Horche)
-- Referencia teórica: Tema "8. BuenasPracticas.pdf" (Vistas e Índices)
-- =============================================================================


-- =============================================================================
-- APARTADO 4.2: VISTAS (0,5 puntos)
-- Fundamento teórico (Tema 8 - Diapositivas 9 a 12):
--   Una vista es una consulta SQL almacenada como si fuera una tabla virtual.
--   No guarda datos físicamente (salvo que sea materializada), sino que muestra
--   los datos en tiempo real. Sus principales objetivos son:
--     - Simplificar consultas: reutilizar una consulta con varios JOIN sin
--       tener que reescribirla continuamente.
--     - Seguridad: mostrar solo las columnas necesarias y ocultar información
--       sensible (salarios, DNI, tutor legal, etc.).
--     - Consistencia, organización y limpieza del código SQL.
--   Nota teórica sobre actualización (Diapositiva 12):
--     En PostgreSQL solo las vistas simples sobre una tabla (sin JOIN, GROUP BY,
--     DISTINCT ni funciones) son directamente actualizables con UPDATE/INSERT.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- [VISTA 1] Simplificar una consulta habitual: v_control_cuotas_jugadores
-- -----------------------------------------------------------------------------
-- Finalidad y justificación:
--   Reutiliza una consulta habitual y compleja de la administración del club
--   (perfil rol_administracion del Apartado 3) que combina 5 tablas mediante
--   JOIN (cuota, jugador, persona, equipo y club) para consultar los recibos
--   mensuales junto con el nombre del jugador, su categoría, la sección del
--   club y el responsable de pago, sin tener que reescribir los 4 JOIN cada vez.
-- -----------------------------------------------------------------------------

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

-- [CONSULTA DE PRUEBA - VISTA 1]
-- Llamada a la vista para obtener las 15 cuotas pendientes de cobro de mayor
-- importe en 2024 sin necesidad de escribir ningún JOIN:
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


-- -----------------------------------------------------------------------------
-- [VISTA 2] Mostrar solo los campos necesarios: v_directorio_publico_tecnicos
-- -----------------------------------------------------------------------------
-- Finalidad y justificación (Tema 8 - Diapositivas 9 y 11):
--   Siguiendo la buena práctica explicada en teoría ("Así ocultas: Salarios,
--   DNI... Buena práctica real en empresas"), esta vista muestra únicamente
--   las columnas necesarias para el directorio deportivo público del club
--   (nombre y apellidos del técnico, titulación deportiva, categoría del equipo
--   y rol), ocultando información sensible y confidencial como el DNI (p.dni)
--   y el sueldo mensual (ent.salario).
-- -----------------------------------------------------------------------------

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

-- [CONSULTA DE PRUEBA - VISTA 2]
-- Llamada a la vista comprobando que solo devuelve los campos deportivos
-- necesarios (sin exponer DNI ni salario):
SELECT
    nombre_entrenador,
    titulacion_deportiva,
    categoria_equipo,
    rol_tecnico
FROM v_directorio_publico_tecnicos
WHERE rol_tecnico IN ('Primer Entrenador', 'Manager', 'Mister')
ORDER BY categoria_equipo ASC, nombre_entrenador ASC
LIMIT 15;



-- =============================================================================
-- APARTADO 4.3: ÍNDICES (0,25 puntos)
-- Fundamento teórico (Tema 8 - Diapositivas 13 y 14):
--   Un índice es una estructura interna (similar al índice de un libro) que
--   permite buscar datos más rápido:
--     - Sin índice -> PostgreSQL revisa todas las filas de la tabla
--                     (búsqueda secuencial / Seq Scan).
--     - Con índice -> PostgreSQL va directo a las filas correctas
--                     (búsqueda tipo árbol B-Tree / Index Scan).
--
-- 1. TABLA Y COLUMNA SOBRE LA QUE SE APLICA:
--    - Tabla:   cuota
--    - Columna: dni_jugador
--
-- 2. JUSTIFICACIÓN DE SU UTILIDAD (Reglas prácticas de la Diapositiva 14):
--    Cumple todas las reglas prácticas vistas en teoría sobre cuándo crear un índice:
--    a) Columna usada frecuentemente en WHERE:
--       Se filtra por dni_jugador de forma constante, por ejemplo dentro de la
--       función deuda_jugador(p_dni) creada en el Apartado 2.1:
--       (SELECT SUM(importe) FROM cuota WHERE dni_jugador = p_dni AND pagada = FALSE).
--    b) Columna usada en JOIN entre tablas:
--       Se utiliza en la condición de reunión (JOIN cuota c ON j.dni = c.dni_jugador)
--       en las Consultas 1, 6, 7 y 10 del Apartado 1 y en la vista
--       v_control_cuotas_jugadores.
--    c) Columna de búsqueda habitual (DNI) en una tabla grande:
--       Mientras que la clave primaria (id_cuota) ya tiene índice automático,
--       PostgreSQL no indexa automáticamente las claves foráneas (dni_jugador).
--       Además, a diferencia de columnas booleanas con pocos valores como
--       'pagada' (TRUE/FALSE, donde la teoría indica NO crear un índice, igual
--       que en el ejemplo 'sexo M/F'), dni_jugador tiene alta cardinalidad
--       (> 1.000 jugadores distintos).
--
-- 3. POSIBLES INCONVENIENTES (Diapositivas 13 y 14):
--    - Ocupa espacio adicional en disco y memoria para almacenar el árbol B-Tree.
--    - Ralentiza un poco las operaciones INSERT, UPDATE y DELETE sobre la tabla
--      cuota (como la carga masiva o el procedimiento registrar_pago_cuota), ya
--      que PostgreSQL debe actualizar el índice cuando cambian los datos.
-- =============================================================================

CREATE INDEX IF NOT EXISTS idx_cuota_dni_jugador
ON cuota (dni_jugador);

-- [COMPROBACIÓN DEL ÍNDICE CREADO]
SELECT
    tablename AS tabla,
    indexname AS nombre_indice,
    indexdef  AS definicion_sql
FROM pg_indexes
WHERE tablename = 'cuota';

-- [CONSULTA DE PRUEBA DEL ÍNDICE]
-- Búsqueda de las cuotas de un jugador por su DNI (y ejecución de la función
-- deuda_jugador del Apartado 2.1 que filtra internamente por dni_jugador):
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
