-- CLUB DE FUTBOL HORCHE: COMPROBACION DE PERMISOS
-- Este script NO crea tablas ni cambia los datos.
-- Ejecutar desde Query Tool de la BD G1T2_Tarea2, conectado como postgres.
-- IMPORTANTE: NO pulsar F5 sobre TODO el archivo a la vez.
-- Seleccionar con el raton cada BLOQUE (las sentencias SQL entre marcas)
-- y pulsar F5. Las pruebas denegadas deben fallar a proposito.
-- SET ROLE cambia temporalmente los permisos utilizados en la conexion.

-- ================================================================
-- PRUEBA 1. ADMINISTRACION: CONSULTAR CUOTAS (PERMITIDA)
-- Seleccionar SOLO las tres instrucciones siguientes y pulsar F5.
-- Esperado: seis cuotas en Data Output; usuario_activo = usuario_administracion.
-- ================================================================
RESET ROLE;
SET ROLE usuario_administracion;
SELECT current_user AS usuario_activo, id_cuota, importe, pagada
FROM cuota
ORDER BY id_cuota;


-- ================================================================
-- PRUEBA 2. ADMINISTRACION: BORRAR CUOTA (DENEGADA)
-- Seleccionar SOLO el DELETE y pulsar F5.
-- Esperado en Messages: ERROR: permission denied for table cuota.
-- No se elimina ninguna cuota.
-- ================================================================
DELETE FROM cuota WHERE id_cuota = 3;


-- ================================================================
-- PRUEBA 3. ENTRENADOR: CONSULTAR ENTRENAMIENTOS (PERMITIDA)
-- Seleccionar SOLO las tres instrucciones siguientes y pulsar F5.
-- Esperado: sesiones en Data Output; usuario_activo = usuario_entrenador.
-- ================================================================
RESET ROLE;
SET ROLE usuario_entrenador;
SELECT current_user AS usuario_activo, id_sesion, id_campo
FROM sesion_entrenamiento
ORDER BY id_sesion;


-- ================================================================
-- PRUEBA 4. ENTRENADOR: CONSULTAR CUOTAS (DENEGADA)
-- Seleccionar SOLO el SELECT y pulsar F5.
-- Esperado en Messages: ERROR: permission denied for table cuota.
-- ================================================================
SELECT * FROM cuota;


-- ================================================================
-- FIN: VOLVER AL ADMINISTRADOR
-- Seleccionar ambas instrucciones y pulsar F5.
-- Esperado: usuario_activo = postgres (si esa era tu conexion).
-- ================================================================
RESET ROLE;
SELECT current_user AS usuario_activo;

-- NOTA: si tras una prueba fallida aparece «current transaction is aborted»,
-- ejecutar ROLLBACK; por separado y continuar por el siguiente bloque.
-- Es normal que las PRUEBAS 2 y 4 muestren errores: esos son los resultados.
