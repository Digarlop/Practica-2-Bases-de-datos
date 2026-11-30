-- Comprobamos los importes de las cuotas antes de guardarlos.
-- Así evitamos que se inserte o actualice una cuota con importe negativo.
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
