
SELECT
    current_database() AS base_de_datos_restaurada,
    current_user       AS usuario_conectado,
    NOW()              AS fecha_comprobacion;

SELECT
    table_schema AS esquema,
    table_name   AS nombre_objeto,
    table_type   AS tipo_objeto
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_type, table_name;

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
SELECT * FROM v_control_cuotas_jugadores LIMIT 5;
SELECT * FROM v_directorio_publico_tecnicos LIMIT 5;
SELECT indexname, indexdef FROM pg_indexes WHERE tablename = 'cuota';
SELECT deuda_jugador('10000001S') AS comprobacion_funcion_restaurada;
