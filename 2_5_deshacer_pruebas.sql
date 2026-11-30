-- Ejecutar este archivo después del 2_4, sin cambiar de pestaña.
-- Así deshacemos las modificaciones hechas durante las pruebas.
ROLLBACK;

SELECT
    deuda_jugador('11111111C') AS deuda_despues_rollback,
    (SELECT pagada FROM cuota WHERE id_cuota = 4) AS cuota_4_pagada,
    (SELECT importe FROM cuota WHERE id_cuota = 5) AS cuota_5_importe_original;

-- Con los datos originales, esperamos: 0, true y 30.50.
