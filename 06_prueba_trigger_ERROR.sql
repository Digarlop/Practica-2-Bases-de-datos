-- EJECUTAR POR SEPARADO, DESPUES DEL 05b (ROLLBACK).
-- Aqui QUEREMOS VER UN ERROR: es la prueba de que el trigger bloquea el importe negativo.
-- Capturar el mensaje en la pestana Messages.
UPDATE cuota SET importe = -1 WHERE id_cuota = 3;
-- Esperado: ERROR: El importe no puede ser negativo.
-- El UPDATE fallido no cambia la cuota.
