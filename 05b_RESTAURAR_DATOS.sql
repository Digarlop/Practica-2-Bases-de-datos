-- EJECUTAR EN LA MISMA PESTANA/CONEXION DONDE SE EJECUTO EL 05.
-- Revierte los cambios temporales y muestra datos finales para comprobarlo.
ROLLBACK;

SELECT
    deuda_jugador('11111111C') AS deuda_despues_rollback,
    (SELECT pagada FROM cuota WHERE id_cuota = 4) AS cuota_4_pagada,
    (SELECT importe FROM cuota WHERE id_cuota = 5) AS cuota_5_importe_original;

-- Esperado con las tablas originales del T1: 0 | true | 30.50.
