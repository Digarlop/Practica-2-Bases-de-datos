-- Esta prueba debe fallar: intentamos poner un importe negativo.
-- Ejecutarla sola, después de deshacer las pruebas anteriores con el 2_5.
-- El mensaje debería ser: El importe no puede ser negativo.
UPDATE cuota SET importe = -1 WHERE id_cuota = 3;
-- Si aparece ese error, la cuota no se ha modificado.
