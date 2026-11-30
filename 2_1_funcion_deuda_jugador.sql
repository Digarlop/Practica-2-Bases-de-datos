-- Calculamos el dinero que tiene pendiente de pago un jugador a partir de su DNI.
CREATE OR REPLACE FUNCTION deuda_jugador(p_dni VARCHAR(9))
RETURNS NUMERIC AS $$
DECLARE
    v_total NUMERIC;
BEGIN
    SELECT SUM(importe) INTO v_total
    FROM cuota
    WHERE dni_jugador = p_dni
      AND pagada = FALSE;

    IF v_total IS NULL THEN
        RETURN 0;
    END IF;

    RETURN v_total;
END;
$$ LANGUAGE plpgsql;
