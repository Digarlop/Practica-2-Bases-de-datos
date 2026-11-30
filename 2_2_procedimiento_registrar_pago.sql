-- Al registrar un pago, marcamos la cuota como pagada y guardamos la fecha.
CREATE OR REPLACE PROCEDURE registrar_pago_cuota(p_id_cuota INTEGER)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE cuota
    SET pagada = TRUE,
        fecha_pago = CURRENT_DATE
    WHERE id_cuota = p_id_cuota
      AND pagada = FALSE;
END;
$$;
