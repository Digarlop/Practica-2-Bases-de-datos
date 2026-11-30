-- Comprobamos qué puede hacer cada usuario del club.
-- Abrir este archivo como postgres, en G1T2_Tarea2.
-- No ejecutar todo junto: seleccionar cada prueba y pulsar F5.
-- SET ROLE nos permite probar los permisos desde esta misma conexión.

-- 1. Administración consulta las cuotas. Seleccionar estas tres instrucciones.
-- Deben mostrarse las cuotas y el usuario activo.
RESET ROLE;
SET ROLE usuario_administracion;
SELECT current_user AS usuario_activo, id_cuota, importe, pagada
FROM cuota
ORDER BY id_cuota;


-- 2. Administración intenta borrar una cuota. Ejecutar solo el DELETE.
-- Debe salir un error de permisos y la cuota debe seguir en la tabla.
DELETE FROM cuota WHERE id_cuota = 3;


-- 3. El entrenador consulta los entrenamientos. Ejecutar estas tres instrucciones.
-- Deben mostrarse las sesiones y el usuario activo.
RESET ROLE;
SET ROLE usuario_entrenador;
SELECT current_user AS usuario_activo, id_sesion, id_campo
FROM sesion_entrenamiento
ORDER BY id_sesion;


-- 4. El entrenador intenta consultar las cuotas. Ejecutar solo el SELECT.
-- Debe aparecer un error de permisos.
SELECT * FROM cuota;


-- Para terminar, recuperamos el usuario de la conexión original.
-- Ejecutar las dos instrucciones siguientes.
RESET ROLE;
SELECT current_user AS usuario_activo;

-- Si aparece un error de transacción abortada, ejecutar ROLLBACK antes de continuar.
-- Los errores de las pruebas 2 y 4 son intencionados.
