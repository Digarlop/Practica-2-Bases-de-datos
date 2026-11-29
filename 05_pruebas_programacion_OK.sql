-- PRUEBAS VISIBLES - EJECUTAR F5 COMPLETO EN UNA MISMA PESTANA DE QUERY TOOL.
-- Antes: instalar los SQL 01, 02 y 03 del trabajo.
-- Dejamos una transaccion abierta hasta tomar la captura del resultado.
-- Despues de la captura, en LA MISMA PESTANA, ejecutar 05b_RESTAURAR_DATOS.sql.

BEGIN;

-- 2.1 FUNCION: simulamos una cuota pendiente de 25 euros.
UPDATE cuota
SET pagada = FALSE, fecha_pago = NULL
WHERE id_cuota = 3;

-- 2.2 PROCEDIMIENTO: simulamos que la cuota 4 esta pendiente y la pagamos.
UPDATE cuota
SET pagada = FALSE, fecha_pago = NULL
WHERE id_cuota = 4;
CALL registrar_pago_cuota(4);

-- 2.3 TRIGGER: comprobamos que permite un importe valido.
UPDATE cuota
SET importe = 26
WHERE id_cuota = 5;

-- ESTE SELECT ES EL ULTIMO COMANDO: muestra una fila con 4 resultados.
SELECT
    deuda_jugador('11111111C') AS funcion_deuda_25_euros,
    (SELECT pagada FROM cuota WHERE id_cuota = 4) AS procedimiento_pagada_true,
    (SELECT fecha_pago FROM cuota WHERE id_cuota = 4) AS procedimiento_fecha_pago,
    (SELECT importe FROM cuota WHERE id_cuota = 5) AS trigger_importe_26;

-- Esperado: 25.00 | true | fecha actual | 26.00.
-- CAPTURA la tabla Data Output. DESPUES ejecuta 05b en ESTA MISMA PESTANA.
