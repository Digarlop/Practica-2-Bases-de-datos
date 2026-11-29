-- =============================================================================
-- TRABAJO PRÁCTICO 2 - FASE 4: BUENAS PRÁCTICAS Y CARGA DE DATOS
-- APARTADO 4.4: COPIA DE SEGURIDAD Y RESTAURACIÓN (0,75 puntos)
-- Base de Datos Original:   G1T2_Tarea2
-- Base de Datos Restaurada: G1T2_Tarea2_restaurada
-- Referencia teórica: Tema "8. BuenasPracticas.pdf" (Diapositivas 6, 7 y 8)
-- =============================================================================
-- Fundamento teórico y buenas prácticas aplicadas (Diapositivas 6 y 7):
--   - Política 3-2-1 / Triple ubicación: servidor local, servidor externo/NAS y nube.
--   - Automatización de copias (tareas programadas en Windows / cron en Linux).
--   - Conservación mínima de 30 días (6 meses - 1 año para archivos críticos).
--   - Cifrado de copias con datos sensibles y registro de auditoría.
--   - Regla de oro vista en clase: "Un backup que no se restaura = backup inútil".
--     Por ello se restaura en una base de datos de prueba distinta de la original.
-- =============================================================================


-- =============================================================================
-- PASO 1: COMANDOS UTILIZADOS EN TERMINAL (SEGÚN DIAPOSITIVA 8 DE TEORÍA)
-- =============================================================================
-- Sintaxis exacta vista en clase (Tema 8, Diapositiva 8):
--   -U postgres               -> usuario administrador
--   -F c                      -> formato comprimido (custom) de PostgreSQL
--   -f G1T2_Tarea2.backup     -> archivo destino de la copia de seguridad
--   G1T2_Tarea2               -> nombre de la base de datos original
--   createdb                  -> crea la nueva base de datos destino
--   pg_restore -d ...         -> restaura el backup en la base de datos distinta
--
-- -----------------------------------------------------------------------------
-- 1.A) Comandos estándar (si PostgreSQL está en el PATH del sistema):
-- -----------------------------------------------------------------------------
/*
pg_dump -U postgres -F c -f G1T2_Tarea2.backup G1T2_Tarea2
createdb -U postgres G1T2_Tarea2_restaurada
pg_restore -U postgres -d G1T2_Tarea2_restaurada G1T2_Tarea2.backup
*/

-- -----------------------------------------------------------------------------
-- 1.B) Los mismos 3 comandos con la ruta completa de PostgreSQL 18 en Windows
--      (para ejecutar directamente en PowerShell sin depender del PATH):
-- -----------------------------------------------------------------------------
/*
& "C:\Program Files\PostgreSQL\18\bin\pg_dump.exe" -U postgres -F c -f "G1T2_Tarea2.backup" G1T2_Tarea2
& "C:\Program Files\PostgreSQL\18\bin\createdb.exe" -U postgres G1T2_Tarea2_restaurada
& "C:\Program Files\PostgreSQL\18\bin\pg_restore.exe" -U postgres -d G1T2_Tarea2_restaurada "G1T2_Tarea2.backup"
*/

-- -----------------------------------------------------------------------------
-- 1.C) Alternativa en formato SQL texto plano (backup_horche.sql):
-- -----------------------------------------------------------------------------
/*
& "C:\Program Files\PostgreSQL\18\bin\pg_dump.exe" -U postgres -F p -f "backup_horche.sql" G1T2_Tarea2
& "C:\Program Files\PostgreSQL\18\bin\createdb.exe" -U postgres G1T2_Tarea2_restaurada
& "C:\Program Files\PostgreSQL\18\bin\psql.exe" -U postgres -d G1T2_Tarea2_restaurada -f "backup_horche.sql"
*/



-- =============================================================================
-- PASO 2: COMPROBACIÓN EN LA BASE DE DATOS RESTAURADA (G1T2_Tarea2_restaurada)
--         Ejecutar en Query Tool conectado a la BD "G1T2_Tarea2_restaurada"
-- =============================================================================

-- 2.1) Comprobar que estamos conectados a la base de datos nueva (distinta de la original):
SELECT
    current_database() AS base_de_datos_restaurada,
    current_user       AS usuario_conectado,
    NOW()              AS fecha_comprobacion;

-- 2.2) Comprobar que se han recuperado las 14 tablas y las 2 vistas del modelo:
SELECT
    table_schema AS esquema,
    table_name   AS nombre_objeto,
    table_type   AS tipo_objeto
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_type, table_name;

-- 2.3) Comprobar que se han recuperado todos los datos (incluyendo la carga masiva):
SELECT '01. club' AS tabla, COUNT(*) AS registros_recuperados FROM club
UNION ALL
SELECT '02. equipo', COUNT(*) FROM equipo
UNION ALL
SELECT '03. campo', COUNT(*) FROM campo
UNION ALL
SELECT '04. directivo', COUNT(*) FROM directivo
UNION ALL
SELECT '05. persona', COUNT(*) FROM persona
UNION ALL
SELECT '06. jugador', COUNT(*) FROM jugador
UNION ALL
SELECT '07. entrenador', COUNT(*) FROM entrenador
UNION ALL
SELECT '08. socio', COUNT(*) FROM socio
UNION ALL
SELECT '09. entrena', COUNT(*) FROM entrena
UNION ALL
SELECT '10. cuota', COUNT(*) FROM cuota
UNION ALL
SELECT '11. patrocinador', COUNT(*) FROM patrocinador
UNION ALL
SELECT '12. patrocina', COUNT(*) FROM patrocina
UNION ALL
SELECT '13. sesion_entrenamiento', COUNT(*) FROM sesion_entrenamiento
UNION ALL
SELECT '14. material', COUNT(*) FROM material
ORDER BY tabla;

-- 2.4) Comprobar que también se han recuperado las vistas, el índice y la función del Apartado 2:
SELECT * FROM v_control_cuotas_jugadores LIMIT 5;
SELECT * FROM v_directorio_publico_tecnicos LIMIT 5;
SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'cuota';
SELECT deuda_jugador('10000001S') AS comprobacion_funcion_restaurada;
