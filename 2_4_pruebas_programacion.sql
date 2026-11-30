-- Probamos juntos la función, el procedimiento y el trigger.
-- Ejecutar todo este archivo después de crear los tres elementos.
-- Los cambios son temporales: al terminar ejecutaremos el archivo 2_5
-- desde esta misma pestaña para recuperar los datos.

BEGIN;

-- Dejamos la cuota 3 como pendiente para comprobar la función.
UPDATE cuota
SET pagada = FALSE, fecha_pago = NULL
WHERE id_cuota = 3;

-- Marcamos la cuota 4 como pendiente y después registramos su pago.
UPDATE cuota
SET pagada = FALSE, fecha_pago = NULL
WHERE id_cuota = 4;
CALL registrar_pago_cuota(4);

-- Probamos que se acepta un importe positivo.
UPDATE cuota
SET importe = 26
WHERE id_cuota = 5;

-- Reunimos los resultados en una fila para poder verlos de un vistazo.
SELECT
    deuda_jugador('11111111C') AS funcion_deuda_25_euros,
    (SELECT pagada FROM cuota WHERE id_cuota = 4) AS procedimiento_pagada_true,
    (SELECT fecha_pago FROM cuota WHERE id_cuota = 4) AS procedimiento_fecha_pago,
    (SELECT importe FROM cuota WHERE id_cuota = 5) AS trigger_importe_26;

-- Con los datos originales deberían salir: 25.00, true, fecha de hoy y 26.00.
-- Después, ejecutar 2_5 en esta misma pestaña.
