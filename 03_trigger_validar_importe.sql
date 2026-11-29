-- 2.3 TRIGGER: impide cuotas con importe negativo (INSERT/UPDATE).
-- La tabla cuota del Trabajo 1 no tiene un CHECK para este caso.
CREATE OR REPLACE FUNCTION validar_importe()
RETURNS trigger AS $$
BEGIN
    IF NEW.importe < 0 THEN
        RAISE EXCEPTION 'El importe no puede ser negativo';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER comprobar_importe
BEFORE INSERT OR UPDATE ON cuota
FOR EACH ROW
EXECUTE FUNCTION validar_importe();
