--
-- PostgreSQL database dump (Base de Datos G1T2_Tarea2 - C.F. Horche)
-- Dumped by pg_dump version 18.6
--

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

CREATE TABLE club(
id_club INTEGER NOT NULL,
nombre VARCHAR NOT NULL,
CONSTRAINT pk_club_id_club PRIMARY KEY(id_club)
);
CREATE TABLE equipo(
id_equipo INTEGER NOT NULL,
categoria VARCHAR,
id_club INTEGER NOT NULL,
CONSTRAINT pk_equipo_id_equipo PRIMARY KEY(id_equipo),
CONSTRAINT fk_equipo_id_club FOREIGN KEY(id_club)
	REFERENCES club(id_club)
);
CREATE TABLE persona (
    dni VARCHAR(9) NOT NULL,
    nombre VARCHAR NOT NULL,
    apellidos VARCHAR NOT NULL,
    CONSTRAINT pk_persona_dni PRIMARY KEY (dni)
);


CREATE TABLE jugador (
    dni VARCHAR(9) NOT NULL,
    fecha_nacimiento DATE,
    posicion VARCHAR(50),
    tutor_legal VARCHAR,
    id_equipo INTEGER,
    CONSTRAINT pk_jugador_dni PRIMARY KEY (dni),
    CONSTRAINT fk_jugador_dni FOREIGN KEY (dni) 
        REFERENCES persona(dni),
    CONSTRAINT fk_jugador_equipo FOREIGN KEY (id_equipo) 
        REFERENCES equipo(id_equipo)
);

CREATE TABLE entrenador (
    dni VARCHAR(9) NOT NULL,
    titulacion VARCHAR,
    salario NUMERIC(10, 2),
    CONSTRAINT pk_entrenador_dni PRIMARY KEY (dni),
    CONSTRAINT fk_entrenador_dni FOREIGN KEY (dni) 
        REFERENCES persona(dni)
);

CREATE TABLE socio (
    dni VARCHAR(9) NOT NULL,
    num_socio INTEGER NOT NULL,
    CONSTRAINT pk_socio_dni PRIMARY KEY (dni),
    CONSTRAINT fk_socio_dni FOREIGN KEY (dni) 
        REFERENCES persona(dni),
    CONSTRAINT uq_socio_num UNIQUE (num_socio)
);

CREATE TABLE directivo (
    dni VARCHAR(9) NOT NULL,
    cargo VARCHAR,
    salario NUMERIC(10, 2),
    CONSTRAINT pk_directivo_dni PRIMARY KEY (dni),
    CONSTRAINT fk_directivo_dni FOREIGN KEY (dni) 
        REFERENCES persona(dni)
);

CREATE TABLE entrena (
    dni_entrenador VARCHAR(9) NOT NULL,
    id_equipo INTEGER NOT NULL,
    rol VARCHAR,
    CONSTRAINT pk_entrena PRIMARY KEY (dni_entrenador, id_equipo),
    CONSTRAINT fk_entrena_entrenador FOREIGN KEY (dni_entrenador) 
        REFERENCES entrenador(dni),
    CONSTRAINT fk_entrena_equipo FOREIGN KEY (id_equipo) 
        REFERENCES equipo(id_equipo)
);

CREATE TABLE cuota (
    id_cuota INTEGER NOT NULL,
    mes INTEGER NOT NULL,
    año INTEGER NOT NULL,
    importe NUMERIC(10, 2) NOT NULL,
    pagada BOOLEAN DEFAULT FALSE,
    fecha_pago DATE,
    dni_jugador VARCHAR(9) NOT NULL,
    CONSTRAINT pk_cuota PRIMARY KEY (id_cuota),
    CONSTRAINT fk_cuota_jugador FOREIGN KEY (dni_jugador) 
        REFERENCES jugador(dni)
);

CREATE TABLE patrocinador (
    id_patrocinador INTEGER NOT NULL,
    nombre VARCHAR NOT NULL,
    CONSTRAINT pk_patrocinador PRIMARY KEY (id_patrocinador)
);

CREATE TABLE patrocina (
    id_patrocinador INTEGER NOT NULL,
    id_club INTEGER NOT NULL,
    aporte NUMERIC(10, 2),
    CONSTRAINT pk_patrocina PRIMARY KEY (id_patrocinador, id_club),
    CONSTRAINT fk_patrocina_patrocinador FOREIGN KEY (id_patrocinador) 
        REFERENCES patrocinador(id_patrocinador),
    CONSTRAINT fk_patrocina_club FOREIGN KEY (id_club) 
        REFERENCES club(id_club)
);

CREATE TABLE campo (
    id_campo INTEGER NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    CONSTRAINT pk_campo PRIMARY KEY (id_campo)
);
CREATE TABLE sesion_entrenamiento (
    id_sesion INTEGER NOT NULL,
    dia_semana VARCHAR,
    hora_inicio TIME,
    hora_fin TIME,
    id_equipo INTEGER NOT NULL,
    id_campo INTEGER NOT NULL,
    CONSTRAINT pk_sesion PRIMARY KEY (id_sesion),
    CONSTRAINT fk_sesion_equipo FOREIGN KEY (id_equipo) 
        REFERENCES equipo(id_equipo),
    CONSTRAINT fk_sesion_campo FOREIGN KEY (id_campo) 
        REFERENCES campo(id_campo)
);


CREATE TABLE material (
    id_material INTEGER NOT NULL,
    tipo VARCHAR,
    cantidad INTEGER NOT NULL DEFAULT 0,
    estado VARCHAR,
    id_equipo INTEGER NOT NULL,
    CONSTRAINT pk_material PRIMARY KEY (id_material),
    CONSTRAINT fk_material_equipo FOREIGN KEY (id_equipo) 
        REFERENCES equipo(id_equipo)
);



-- 2.1 FUNCION: total pendiente de cuotas de un jugador.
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

-- 2.2 PROCEDIMIENTO: marca como pagada una cuota pendiente.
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

-- CLUB
INSERT INTO club (id_club, nombre) VALUES (1, 'Primer equipo');
INSERT INTO club (id_club, nombre) VALUES (2, 'Juvenil');
INSERT INTO club (id_club, nombre) VALUES (3, 'Cadete');
INSERT INTO club (id_club, nombre) VALUES (4, 'Infantil');
INSERT INTO club (id_club, nombre) VALUES (5, 'Femenino');
INSERT INTO club (id_club, nombre) VALUES (6, 'Alevin');
INSERT INTO club (id_club, nombre) VALUES (7, 'Benjamin');
INSERT INTO club (id_club, nombre) VALUES (8, 'Prebenjamin');
INSERT INTO club (id_club, nombre) VALUES (9, 'Filial');
INSERT INTO club (id_club, nombre) VALUES (10, 'Veteranos');

-- EQUIPO
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (1, 'Senior', 1);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (2, 'Juvenil A', 1);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (3, 'Cadete', 2);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (4, 'Infantil', 2);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (5, 'Senior Femenino', 3);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (6, 'Alevin', 4);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (7, 'Benjamin', 5);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (8, 'Prebenjamin', 6);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (9, 'Senior B', 7);
INSERT INTO equipo (id_equipo, categoria, id_club) VALUES (10, 'Veteranos', 8);

-- PERSONA
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111A', 'Juan', 'Perez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111B', 'Pedro', 'Gomez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111C', 'Luis', 'Ruiz');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111D', 'Carlos', 'Sanz');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111E', 'Jorge', 'Díaz');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111F', 'Mario', 'Luna');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111G', 'Pablo', 'Mora');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111H', 'Raul', 'Rios');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111I', 'Diego', 'Vera');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('11111111J', 'David', 'Cano');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222A', 'Jose', 'Mourinho');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222B', 'Pep', 'Guardiola');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222C', 'Diego', 'Simeone');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222D', 'Carlo', 'Ancelotti');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222E', 'Xavi', 'Hernandez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222F', 'Unai', 'Emery');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222G', 'Manuel', 'Pellegrini');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222H', 'Luis', 'Enrique');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222I', 'Marcelino', 'Garcia');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('22222222J', 'Ernesto', 'Valverde');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333A', 'Ana', 'Lopez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333B', 'Maria', 'García');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333C', 'Laura', 'Martínez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333D', 'Elena', 'Sanchez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333E', 'Sara', 'Romero');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333F', 'Carmen', 'Torres');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333G', 'Lucia', 'Navarro');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333H', 'Marta', 'Castro');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333I', 'Paula', 'Ortiz');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('33333333J', 'Sofia', 'Rubio');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444A', 'Florentino', 'Perez');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444B', 'Joan', 'Laporta');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444C', 'Enrique', 'Cerezo');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444D', 'Pepe', 'Castro');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444E', 'Peter', 'Lim');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444F', 'Angel', 'Haro');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444G', 'Fernando', 'Roig');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444H', 'Jon', 'Uriarte');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444I', 'Jokin', 'Aperribay');
INSERT INTO persona (dni, nombre, apellidos) VALUES ('44444444J', 'Carlos', 'Mouriño');

-- JUGADOR
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111A', '2005-01-10', 'Delantero', NULL, 1);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111B', '2006-02-15', 'Defensa', NULL, 2);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111C', '2007-03-20', 'Centrocampista', 'Maria Ruiz', 3);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111D', '2008-04-25', 'Portero', 'Antonio Sanz', 4);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111E', '2005-05-30', 'Delantero', NULL, 5);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111F', '2009-06-05', 'Defensa', 'Laura Luna', 6);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111G', '2010-07-10', 'Centrocampista', 'Pedro Mora', 7);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111H', '2011-08-15', 'Delantero', 'Luis Rios', 8);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111I', '2004-09-20', 'Portero', NULL, 9);
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo) VALUES ('11111111J', '1985-10-25', 'Defensa', NULL, 10);

-- ENTRENADOR
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222A', 'Nivel 3 - UEFA Pro', 5000.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222B', 'Nivel 3 - UEFA Pro', 6000.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222C', 'Nivel 3 - UEFA Pro', 5500.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222D', 'Nivel 3 - UEFA Pro', 7000.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222E', 'Nivel 3 - UEFA Pro', 4500.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222F', 'Nivel 2 - Avanzado', 3000.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222G', 'Nivel 2 - Avanzado', 3200.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222H', 'Nivel 1 - Basico', 1500.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222I', 'Nivel 1 - Basico', 1600.00);
INSERT INTO entrenador (dni, titulacion, salario) VALUES ('22222222J', 'Monitor Deportivo', 1000.00);

-- SOCIO
INSERT INTO socio (dni, num_socio) VALUES ('33333333A', 1001);
INSERT INTO socio (dni, num_socio) VALUES ('33333333B', 1002);
INSERT INTO socio (dni, num_socio) VALUES ('33333333C', 1003);
INSERT INTO socio (dni, num_socio) VALUES ('33333333D', 1004);
INSERT INTO socio (dni, num_socio) VALUES ('33333333E', 1005);
INSERT INTO socio (dni, num_socio) VALUES ('33333333F', 1006);
INSERT INTO socio (dni, num_socio) VALUES ('33333333G', 1007);
INSERT INTO socio (dni, num_socio) VALUES ('33333333H', 1008);
INSERT INTO socio (dni, num_socio) VALUES ('33333333I', 1009);
INSERT INTO socio (dni, num_socio) VALUES ('33333333J', 1010);

-- DIRECTIVO
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444A', 'Presidente', 0.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444B', 'Vicepresidente', 0.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444C', 'Tesorero', 1500.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444D', 'Secretario', 1200.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444E', 'Vocal', 500.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444F', 'Director Deportivo', 4000.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444G', 'Jefe de Prensa', 2500.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444H', 'Coordinador', 2000.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444I', 'Delegado', 800.00);
INSERT INTO directivo (dni, cargo, salario) VALUES ('44444444J', 'Relaciones Publicas', 1800.00);

-- ENTRENA
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222A', 1, 'Primer Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222B', 2, 'Primer Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222C', 3, 'Primer Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222D', 4, 'Primer Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222E', 5, 'Segundo Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222F', 6, 'Preparador Fisico');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222G', 7, 'Entrenador Porteros');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222H', 8, 'Primer Entrenador');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222I', 9, 'Asistente');
INSERT INTO entrena (dni_entrenador, id_equipo, rol) VALUES ('22222222J', 10, 'Entrenador Analista');

-- CUOTA
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (1, 1, 2024, 30.50, TRUE, '2024-01-05', '11111111A');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (2, 1, 2024, 30.50, TRUE, '2024-01-10', '11111111B');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (3, 1, 2024, 25.00, FALSE, NULL, '11111111C');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (4, 2, 2024, 30.50, TRUE, '2024-02-02', '11111111D');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (5, 2, 2024, 30.50, FALSE, NULL, '11111111E');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (6, 3, 2024, 20.00, TRUE, '2024-03-01', '11111111F');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (7, 3, 2024, 20.00, TRUE, '2024-03-05', '11111111G');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (8, 4, 2024, 15.00, FALSE, NULL, '11111111H');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (9, 4, 2024, 35.00, TRUE, '2024-04-12', '11111111I');
INSERT INTO cuota (id_cuota, mes, año, importe, pagada, fecha_pago, dni_jugador) VALUES (10, 5, 2024, 10.00, TRUE, '2024-05-08', '11111111J');

-- PATROCINADOR
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (1, 'Nike');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (2, 'Adidas');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (3, 'Puma');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (4, 'Emirates');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (5, 'Rakuten');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (6, 'Spotify');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (7, 'Bwin');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (8, 'Red Bull');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (9, 'Coca Cola');
INSERT INTO patrocinador (id_patrocinador, nombre) VALUES (10, 'Mahou');

-- PATROCINA
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (1, 2, 50000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (2, 1, 60000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (3, 3, 40000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (4, 1, 100000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (6, 2, 90000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (5, 4, 20000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (7, 5, 25000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (8, 6, 15000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (9, 7, 10000.00);
INSERT INTO patrocina (id_patrocinador, id_club, aporte) VALUES (10, 8, 30000.00);

-- CAMPO
INSERT INTO campo (id_campo, nombre) VALUES (1, 'Santiago Bernabeu');
INSERT INTO campo (id_campo, nombre) VALUES (2, 'Camp Nou');
INSERT INTO campo (id_campo, nombre) VALUES (3, 'Metropolitano');
INSERT INTO campo (id_campo, nombre) VALUES (4, 'Mestalla');
INSERT INTO campo (id_campo, nombre) VALUES (5, 'Sanchez Pizjuan');
INSERT INTO campo (id_campo, nombre) VALUES (6, 'Benito Villamarin');
INSERT INTO campo (id_campo, nombre) VALUES (7, 'La Ceramica');
INSERT INTO campo (id_campo, nombre) VALUES (8, 'San Mames');
INSERT INTO campo (id_campo, nombre) VALUES (9, 'Anoeta');
INSERT INTO campo (id_campo, nombre) VALUES (10, 'Balaidos');

-- SESION_ENTRENAMIENTO
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (1, 'Lunes', '10:00', '12:00', 1, 1);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (2, 'Martes', '11:00', '13:00', 2, 2);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (3, 'Miercoles', '16:00', '18:00', 3, 3);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (4, 'Jueves', '17:00', '19:00', 4, 4);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (5, 'Viernes', '18:00', '20:00', 5, 5);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (6, 'Lunes', '19:00', '21:00', 6, 6);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (7, 'Martes', '16:30', '18:30', 7, 7);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (8, 'Miercoles', '17:30', '19:30', 8, 8);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (9, 'Jueves', '10:00', '12:00', 9, 9);
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo) VALUES (10, 'Viernes', '20:00', '22:00', 10, 10);

-- MATERIAL
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (1, 'Balones', 20, 'Nuevo', 1);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (2, 'Conos', 50, 'Usado', 2);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (3, 'Peto', 30, 'Bueno', 3);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (4, 'Redes', 4, 'Desgastado', 4);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (5, 'Pizarras', 2, 'Nuevo', 5);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (6, 'Botiquin', 1, 'Completo', 6);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (7, 'Balones', 15, 'Usado', 7);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (8, 'Conos', 40, 'Nuevo', 8);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (9, 'Picas', 20, 'Bueno', 9);
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo) VALUES (10, 'Vallas', 10, 'Roto', 10);
-- CLUB
UPDATE club SET nombre = 'CF Horche' WHERE id_club = 1;
UPDATE club SET nombre = 'Juvenil Horche' WHERE id_club = 2;
UPDATE club SET nombre = 'Cadete Horche' WHERE id_club = 3;
UPDATE club SET nombre = 'Infantil Horche' WHERE id_club = 4;
UPDATE club SET nombre = 'CF Horche Fem' WHERE id_club = 5;
UPDATE club SET nombre = 'Alevin Horche' WHERE id_club = 6;
UPDATE club SET nombre = 'Benjamin Horche' WHERE id_club = 7;
UPDATE club SET nombre = 'Prebenjamin Horche' WHERE id_club = 8;
UPDATE club SET nombre = 'CF Horche B' WHERE id_club = 9;
UPDATE club SET nombre = 'CF Horche Vet' WHERE id_club = 10;

-- EQUIPO
UPDATE equipo SET categoria = 'Primera Division' WHERE id_equipo = 1;
UPDATE equipo SET categoria = 'Division de Honor' WHERE id_equipo = 2;
UPDATE equipo SET categoria = 'Cadete A' WHERE id_equipo = 3;
UPDATE equipo SET categoria = 'Infantil A' WHERE id_equipo = 4;
UPDATE equipo SET categoria = 'Liga F' WHERE id_equipo = 5;
UPDATE equipo SET categoria = 'Alevin A' WHERE id_equipo = 6;
UPDATE equipo SET categoria = 'Benjamin A' WHERE id_equipo = 7;
UPDATE equipo SET categoria = 'Prebenjamin A' WHERE id_equipo = 8;
UPDATE equipo SET categoria = 'Segunda RFEF' WHERE id_equipo = 9;
UPDATE equipo SET categoria = 'Leyendas' WHERE id_equipo = 10;

-- PERSONA
UPDATE persona SET nombre = 'Juanito' WHERE dni = '11111111A';
UPDATE persona SET nombre = 'Pedrito' WHERE dni = '11111111B';
UPDATE persona SET nombre = 'Luisito' WHERE dni = '11111111C';
UPDATE persona SET apellidos = 'Sanz Perez' WHERE dni = '11111111D';
UPDATE persona SET apellidos = 'Díaz Gomez' WHERE dni = '11111111E';
UPDATE persona SET apellidos = 'Luna Ruiz' WHERE dni = '11111111F';
UPDATE persona SET nombre = 'Josep' WHERE dni = '22222222B';
UPDATE persona SET apellidos = 'Simeone Gonzalez' WHERE dni = '22222222C';
UPDATE persona SET nombre = 'Carletto' WHERE dni = '22222222D';
UPDATE persona SET apellidos = 'Perez Rodriguez' WHERE dni = '44444444A';

-- JUGADOR
UPDATE jugador SET posicion = 'Extremo Derecho' WHERE dni = '11111111A';
UPDATE jugador SET posicion = 'Defensa Central' WHERE dni = '11111111B';
UPDATE jugador SET posicion = 'Mediocentro' WHERE dni = '11111111C';
UPDATE jugador SET tutor_legal = 'Marcos Sanz' WHERE dni = '11111111D';
UPDATE jugador SET posicion = 'Mediapunta' WHERE dni = '11111111E';
UPDATE jugador SET tutor_legal = 'Ana Luna' WHERE dni = '11111111F';
UPDATE jugador SET fecha_nacimiento = '2010-07-11' WHERE dni = '11111111G';
UPDATE jugador SET tutor_legal = 'Carlos Rios' WHERE dni = '11111111H';
UPDATE jugador SET posicion = 'Guardameta' WHERE dni = '11111111I';
UPDATE jugador SET posicion = 'Lateral Izquierdo' WHERE dni = '11111111J';

-- ENTRENADOR
UPDATE entrenador SET salario = 5200.00 WHERE dni = '22222222A';
UPDATE entrenador SET salario = 6500.00 WHERE dni = '22222222B';
UPDATE entrenador SET salario = 5800.00 WHERE dni = '22222222C';
UPDATE entrenador SET salario = 7200.00 WHERE dni = '22222222D';
UPDATE entrenador SET salario = 4800.00 WHERE dni = '22222222E';
UPDATE entrenador SET titulacion = 'Nivel 3 - UEFA Pro' WHERE dni = '22222222F';
UPDATE entrenador SET titulacion = 'Nivel 3 - UEFA Pro' WHERE dni = '22222222G';
UPDATE entrenador SET salario = 1600.00 WHERE dni = '22222222H';
UPDATE entrenador SET salario = 1700.00 WHERE dni = '22222222I';
UPDATE entrenador SET salario = 1200.00 WHERE dni = '22222222J';

-- SOCIO
UPDATE socio SET num_socio = 2001 WHERE dni = '33333333A';
UPDATE socio SET num_socio = 2002 WHERE dni = '33333333B';
UPDATE socio SET num_socio = 2003 WHERE dni = '33333333C';
UPDATE socio SET num_socio = 2004 WHERE dni = '33333333D';
UPDATE socio SET num_socio = 2005 WHERE dni = '33333333E';
UPDATE socio SET num_socio = 2006 WHERE dni = '33333333F';
UPDATE socio SET num_socio = 2007 WHERE dni = '33333333G';
UPDATE socio SET num_socio = 2008 WHERE dni = '33333333H';
UPDATE socio SET num_socio = 2009 WHERE dni = '33333333I';
UPDATE socio SET num_socio = 2010 WHERE dni = '33333333J';

-- DIRECTIVO
UPDATE directivo SET salario = 1000.00 WHERE dni = '44444444A';
UPDATE directivo SET salario = 800.00 WHERE dni = '44444444B';
UPDATE directivo SET salario = 1600.00 WHERE dni = '44444444C';
UPDATE directivo SET salario = 1300.00 WHERE dni = '44444444D';
UPDATE directivo SET salario = 600.00 WHERE dni = '44444444E';
UPDATE directivo SET salario = 4200.00 WHERE dni = '44444444F';
UPDATE directivo SET cargo = 'Director Comunicacion' WHERE dni = '44444444G';
UPDATE directivo SET salario = 2100.00 WHERE dni = '44444444H';
UPDATE directivo SET cargo = 'Delegado de Campo' WHERE dni = '44444444I';
UPDATE directivo SET salario = 1900.00 WHERE dni = '44444444J';

-- ENTRENA
UPDATE entrena SET rol = 'Manager' WHERE dni_entrenador = '22222222A' AND id_equipo = 1;
UPDATE entrena SET rol = 'Manager' WHERE dni_entrenador = '22222222B' AND id_equipo = 2;
UPDATE entrena SET rol = 'Mister' WHERE dni_entrenador = '22222222C' AND id_equipo = 3;
UPDATE entrena SET rol = 'Mister' WHERE dni_entrenador = '22222222D' AND id_equipo = 4;
UPDATE entrena SET rol = '2º Entrenador' WHERE dni_entrenador = '22222222E' AND id_equipo = 5;
UPDATE entrena SET rol = 'Prep. Fisico Jefe' WHERE dni_entrenador = '22222222F' AND id_equipo = 6;
UPDATE entrena SET rol = 'Coach Porteros' WHERE dni_entrenador = '22222222G' AND id_equipo = 7;
UPDATE entrena SET rol = 'Tecnico' WHERE dni_entrenador = '22222222H' AND id_equipo = 8;
UPDATE entrena SET rol = 'Ayudante' WHERE dni_entrenador = '22222222I' AND id_equipo = 9;
UPDATE entrena SET rol = 'Scouting' WHERE dni_entrenador = '22222222J' AND id_equipo = 10;

-- CUOTA
UPDATE cuota SET importe = 35.00 WHERE id_cuota = 1;
UPDATE cuota SET importe = 35.00 WHERE id_cuota = 2;
UPDATE cuota SET pagada = TRUE, fecha_pago = '2024-01-20' WHERE id_cuota = 3;
UPDATE cuota SET importe = 35.00 WHERE id_cuota = 4;
UPDATE cuota SET pagada = TRUE, fecha_pago = '2024-02-15' WHERE id_cuota = 5;
UPDATE cuota SET importe = 25.00 WHERE id_cuota = 6;
UPDATE cuota SET importe = 25.00 WHERE id_cuota = 7;
UPDATE cuota SET pagada = TRUE, fecha_pago = '2024-04-05' WHERE id_cuota = 8;
UPDATE cuota SET importe = 40.00 WHERE id_cuota = 9;
UPDATE cuota SET importe = 15.00 WHERE id_cuota = 10;

-- PATROCINADOR
UPDATE patrocinador SET nombre = 'Nike Sports' WHERE id_patrocinador = 1;
UPDATE patrocinador SET nombre = 'Adidas AG' WHERE id_patrocinador = 2;
UPDATE patrocinador SET nombre = 'Puma SE' WHERE id_patrocinador = 3;
UPDATE patrocinador SET nombre = 'Fly Emirates' WHERE id_patrocinador = 4;
UPDATE patrocinador SET nombre = 'Rakuten TV' WHERE id_patrocinador = 5;
UPDATE patrocinador SET nombre = 'Spotify Premium' WHERE id_patrocinador = 6;
UPDATE patrocinador SET nombre = 'Bwin Sports' WHERE id_patrocinador = 7;
UPDATE patrocinador SET nombre = 'Red Bull Racing' WHERE id_patrocinador = 8;
UPDATE patrocinador SET nombre = 'Coca Cola Zero' WHERE id_patrocinador = 9;
UPDATE patrocinador SET nombre = 'Mahou 5 Estrellas' WHERE id_patrocinador = 10;

-- PATROCINA
UPDATE patrocina SET aporte = 55000.00 WHERE id_patrocinador = 1 AND id_club = 2;
UPDATE patrocina SET aporte = 65000.00 WHERE id_patrocinador = 2 AND id_club = 1;
UPDATE patrocina SET aporte = 45000.00 WHERE id_patrocinador = 3 AND id_club = 3;
UPDATE patrocina SET aporte = 110000.00 WHERE id_patrocinador = 4 AND id_club = 1;
UPDATE patrocina SET aporte = 95000.00 WHERE id_patrocinador = 6 AND id_club = 2;
UPDATE patrocina SET aporte = 25000.00 WHERE id_patrocinador = 5 AND id_club = 4;
UPDATE patrocina SET aporte = 30000.00 WHERE id_patrocinador = 7 AND id_club = 5;
UPDATE patrocina SET aporte = 20000.00 WHERE id_patrocinador = 8 AND id_club = 6;
UPDATE patrocina SET aporte = 15000.00 WHERE id_patrocinador = 9 AND id_club = 7;
UPDATE patrocina SET aporte = 35000.00 WHERE id_patrocinador = 10 AND id_club = 8;

-- CAMPO
UPDATE campo SET nombre = 'Estadio Santiago Bernabeu' WHERE id_campo = 1;
UPDATE campo SET nombre = 'Spotify Camp Nou' WHERE id_campo = 2;
UPDATE campo SET nombre = 'Civitas Metropolitano' WHERE id_campo = 3;
UPDATE campo SET nombre = 'Estadio de Mestalla' WHERE id_campo = 4;
UPDATE campo SET nombre = 'Ramon Sanchez Pizjuan' WHERE id_campo = 5;
UPDATE campo SET nombre = 'Estadio Benito Villamarin' WHERE id_campo = 6;
UPDATE campo SET nombre = 'Estadio de la Ceramica' WHERE id_campo = 7;
UPDATE campo SET nombre = 'Nuevo San Mames' WHERE id_campo = 8;
UPDATE campo SET nombre = 'Reale Arena' WHERE id_campo = 9;
UPDATE campo SET nombre = 'Abanca Balaidos' WHERE id_campo = 10;

-- SESION_ENTRENAMIENTO
UPDATE sesion_entrenamiento SET hora_inicio = '09:30' WHERE id_sesion = 1;
UPDATE sesion_entrenamiento SET hora_inicio = '10:30' WHERE id_sesion = 2;
UPDATE sesion_entrenamiento SET hora_fin = '18:30' WHERE id_sesion = 3;
UPDATE sesion_entrenamiento SET hora_fin = '19:30' WHERE id_sesion = 4;
UPDATE sesion_entrenamiento SET dia_semana = 'Sabado' WHERE id_sesion = 5;
UPDATE sesion_entrenamiento SET dia_semana = 'Domingo' WHERE id_sesion = 6;
UPDATE sesion_entrenamiento SET hora_inicio = '16:00' WHERE id_sesion = 7;
UPDATE sesion_entrenamiento SET hora_inicio = '17:00' WHERE id_sesion = 8;
UPDATE sesion_entrenamiento SET dia_semana = 'Viernes' WHERE id_sesion = 9;
UPDATE sesion_entrenamiento SET hora_fin = '21:30' WHERE id_sesion = 10;

-- MATERIAL
UPDATE material SET cantidad = 25 WHERE id_material = 1;
UPDATE material SET estado = 'Deteriorado' WHERE id_material = 2;
UPDATE material SET cantidad = 35 WHERE id_material = 3;
UPDATE material SET estado = 'Roto' WHERE id_material = 4;
UPDATE material SET cantidad = 3 WHERE id_material = 5;
UPDATE material SET cantidad = 2 WHERE id_material = 6;
UPDATE material SET estado = 'Para tirar' WHERE id_material = 7;
UPDATE material SET cantidad = 45 WHERE id_material = 8;
UPDATE material SET estado = 'Excelente' WHERE id_material = 9;
UPDATE material SET estado = 'Deteriorado' WHERE id_material = 10;
-- CUOTA
DELETE FROM cuota WHERE id_cuota = 10;
DELETE FROM cuota WHERE id_cuota = 9;
DELETE FROM cuota WHERE id_cuota = 8;
DELETE FROM cuota WHERE id_cuota = 7;

-- MATERIAL
DELETE FROM material WHERE id_material = 10;
DELETE FROM material WHERE id_material = 9;

-- SESION_ENTRENAMIENTO
DELETE FROM sesion_entrenamiento WHERE id_sesion = 10;
DELETE FROM sesion_entrenamiento WHERE id_sesion = 9;

-- PATROCINA
DELETE FROM patrocina WHERE id_patrocinador = 10 AND id_club = 8;
DELETE FROM patrocina WHERE id_patrocinador = 9 AND id_club = 7;
-- =============================================================================
-- TRABAJO PRÁCTICO 2 - FASE 4: BUENAS PRÁCTICAS Y CARGA DE DATOS
-- APARTADO 4.1: CARGA MASIVA DE DATOS (0,5 puntos)
-- Base de Datos: G1T2_Tarea2 (C.F. Horche)
-- =============================================================================
-- ORDEN DE EJECUCIÓN RECOMENDADO EN EL TRABAJO PRÁCTICO 2:
--   Ejecutar este script DESPUÉS de haber realizado las pruebas de los
--   apartados 2 y 3 (05_pruebas_programacion_OK.sql, 05b_RESTAURAR_DATOS.sql,
--   06_prueba_trigger_ERROR.sql y 07_pruebas_seguridad.sql), ya que la prueba 07
--   espera mostrar inicialmente las 6 cuotas originales del Trabajo Práctico 1.
--
-- COMPATIBILIDAD CON APARTADOS 2 Y 3:
--   1. Respeta el trigger comprobar_importe (03_trigger_validar_importe.sql):
--      todas las cuotas insertadas tienen importe > 0 (entre 15.00 € y 45.00 €).
--   2. No altera las cuotas 1..6 ni los jugadores iniciales ('11111111A'..'11111111J'),
--      por lo que la función deuda_jugador('11111111C') y el procedimiento
--      registrar_pago_cuota(4) siguen devolviendo exactamente los mismos valores.
--
-- EXCEPCIONES JUSTIFICADAS (tablas con número naturalmente limitado de valores):
--   1. club (25 registros): Secciones, filiales y escuelas de la estructura del
--      C.F. Horche.
--   2. equipo (50 registros): Plantillas y categorías oficiales del club.
--      Mantener 50 equipos permite que los 1.010 jugadores se repartan a razón
--      de ~20 jugadores por plantilla (tamaño real de un equipo de fútbol).
--   3. campo (30 registros): Catálogo físico de instalaciones y campos donde
--      entrenan los equipos del club.
--   4. directivo (50 registros): Miembros de la Junta Directiva y coordinadores
--      de área, acotados por los estatutos del club.
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 0. ASEGURAR REGISTROS BASE (IDEMPOTENCIA)
--    Si la base de datos ya tiene los datos de insert_tablas.sql / update_tablas.sql,
--    ON CONFLICT DO NOTHING conserva los datos existentes sin producir error.
-- -----------------------------------------------------------------------------

INSERT INTO club (id_club, nombre) VALUES
    (1, 'CF Horche'), (2, 'Juvenil Horche'), (3, 'Cadete Horche'),
    (4, 'Infantil Horche'), (5, 'CF Horche Fem'), (6, 'Alevin Horche'),
    (7, 'Benjamin Horche'), (8, 'Prebenjamin Horche'), (9, 'CF Horche B'),
    (10, 'CF Horche Vet')
ON CONFLICT (id_club) DO NOTHING;

INSERT INTO equipo (id_equipo, categoria, id_club) VALUES
    (1, 'Primera Division', 1), (2, 'Division de Honor', 1),
    (3, 'Cadete A', 2), (4, 'Infantil A', 2),
    (5, 'Liga F', 3), (6, 'Alevin A', 4),
    (7, 'Benjamin A', 5), (8, 'Prebenjamin A', 6),
    (9, 'Segunda RFEF', 7), (10, 'Leyendas', 8)
ON CONFLICT (id_equipo) DO NOTHING;

INSERT INTO campo (id_campo, nombre) VALUES
    (1, 'Estadio Santiago Bernabeu'), (2, 'Spotify Camp Nou'),
    (3, 'Civitas Metropolitano'), (4, 'Estadio de Mestalla'),
    (5, 'Ramon Sanchez Pizjuan'), (6, 'Estadio Benito Villamarin'),
    (7, 'Estadio de la Ceramica'), (8, 'Nuevo San Mames'),
    (9, 'Reale Arena'), (10, 'Abanca Balaidos')
ON CONFLICT (id_campo) DO NOTHING;

INSERT INTO patrocinador (id_patrocinador, nombre) VALUES
    (1, 'Nike Sports'), (2, 'Adidas AG'), (3, 'Puma SE'),
    (4, 'Fly Emirates'), (5, 'Rakuten TV'), (6, 'Spotify Premium'),
    (7, 'Bwin Sports'), (8, 'Red Bull Racing'), (9, 'Coca Cola Zero'),
    (10, 'Mahou 5 Estrellas')
ON CONFLICT (id_patrocinador) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 1. TABLA CLUB (Excepción justificada: 25 secciones/clubes asociados)
-- -----------------------------------------------------------------------------
INSERT INTO club (id_club, nombre)
SELECT
    i AS id_club,
    (ARRAY[
        'Escuela Municipal Horche', 'Fundacion CF Horche', 'Academia Horche Promesas',
        'CF Horche Femenino Promesas', 'Agrupacion Deportiva Horche', 'CD Horche Cantera',
        'CF Horche Futsal', 'Asociacion Veteranos Horche', 'Escuela Porteros Horche',
        'CF Horche Inclusivo', 'Seleccion Comarcal Horche', 'Club Filial Alcarria',
        'Escuela Tecnificacion Horche', 'CF Horche Sub-23', 'CF Horche Internacional'
    ])[i - 10] AS nombre
FROM generate_series(11, 25) AS s(i)
ON CONFLICT (id_club) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 2. TABLA EQUIPO (Excepción justificada: 50 equipos/categorías del club)
-- -----------------------------------------------------------------------------
INSERT INTO equipo (id_equipo, categoria, id_club)
SELECT
    i AS id_equipo,
    (ARRAY[
        'Senior Preferente', 'Juvenil B', 'Juvenil C', 'Cadete B', 'Cadete C',
        'Infantil B', 'Infantil C', 'Alevin B', 'Alevin C', 'Benjamin B',
        'Benjamin C', 'Prebenjamin B', 'Prebenjamin C', 'Femenino Senior B',
        'Femenino Juvenil', 'Femenino Cadete', 'Femenino Infantil', 'Femenino Alevin',
        'Sub-23 Promesas', 'Sub-19 Elite'
    ])[((i - 11) % 20) + 1] || ' G' || (((i - 11) / 20) + 1)::TEXT AS categoria,
    ((i - 1) % 25) + 1 AS id_club
FROM generate_series(11, 50) AS s(i)
ON CONFLICT (id_equipo) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 3. TABLA CAMPO (Excepción justificada: 30 campos e instalaciones deportivas)
-- -----------------------------------------------------------------------------
INSERT INTO campo (id_campo, nombre)
SELECT
    i AS id_campo,
    (ARRAY[
        'Campo Municipal San Roque Horche', 'Anexo Municipal Norte Horche',
        'Anexo Municipal Sur Horche', 'Ciudad Deportiva La Alcarria Campo 1',
        'Ciudad Deportiva La Alcarria Campo 2', 'Ciudad Deportiva La Alcarria Campo 3',
        'Polideportivo Municipal Pista Central', 'Polideportivo Municipal Pista Cubierta',
        'Complejo Deportivo Virgen de la Soledad', 'Campo de Hierba Artificial El Picazo',
        'Instalaciones Deportivas Fuente La Mina', 'Estadio Comarcal Pedro Escartin Anexo',
        'Campo Municipal Jeronimo de la Morena', 'Centro de Alto Rendimiento Horche Norte',
        'Centro de Alto Rendimiento Horche Sur', 'Campo Escuela Base Horche 1',
        'Campo Escuela Base Horche 2', 'Campo Entrenamiento Porteros Horche',
        'Pista Polivalente El Mirador', 'Estadio Municipal Villa de Horche'
    ])[i - 10] AS nombre
FROM generate_series(11, 30) AS s(i)
ON CONFLICT (id_campo) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 4. TABLA PERSONA (> 3.000 registros: Jugadores, Entrenadores, Socios, Directivos)
--    Se generan DNIs válidos de 9 caracteres (8 dígitos + letra oficial NIF).
-- -----------------------------------------------------------------------------

-- 4.A) 1.000 Personas para JUGADORES (prefijo numérico 10000001..10001000)
INSERT INTO persona (dni, nombre, apellidos)
SELECT
    (10000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((10000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Alejandro', 'Pablo', 'Daniel', 'David', 'Adrian', 'Javier', 'Alvaro', 'Sergio',
        'Carlos', 'Marcos', 'Mario', 'Hugo', 'Mateo', 'Lucas', 'Leo', 'Martin',
        'Iker', 'Diego', 'Raul', 'Jorge', 'Ruben', 'Ivan', 'Oscar', 'Victor',
        'Lucia', 'Sofia', 'Martina', 'Maria', 'Julia', 'Paula', 'Valeria', 'Emma',
        'Daniela', 'Carla', 'Alma', 'Sara', 'Carmen', 'Elena', 'Claudia', 'Irene'
    ])[((i * 7) % 40) + 1] AS nombre,
    (ARRAY[
        'Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez',
        'Gomez', 'Martin', 'Jimenez', 'Ruiz', 'Hernandez', 'Diaz', 'Moreno', 'Muñoz',
        'Alvarez', 'Romero', 'Alonso', 'Gutierrez', 'Navarro', 'Torres', 'Dominguez', 'Vazquez',
        'Ramos', 'Gil', 'Ramirez', 'Serrano', 'Blanco', 'Molina', 'Morales', 'Suarez',
        'Ortega', 'Delgado', 'Castro', 'Ortiz', 'Rubio', 'Marin', 'Sanz', 'Nuñez'
    ])[((i * 11) % 40) + 1] || ' ' ||
    (ARRAY[
        'Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez',
        'Gomez', 'Martin', 'Jimenez', 'Ruiz', 'Hernandez', 'Diaz', 'Moreno', 'Muñoz',
        'Alvarez', 'Romero', 'Alonso', 'Gutierrez', 'Navarro', 'Torres', 'Dominguez', 'Vazquez',
        'Ramos', 'Gil', 'Ramirez', 'Serrano', 'Blanco', 'Molina', 'Morales', 'Suarez',
        'Ortega', 'Delgado', 'Castro', 'Ortiz', 'Rubio', 'Marin', 'Sanz', 'Nuñez'
    ])[((i * 19) % 40) + 1] AS apellidos
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;

-- 4.B) 1.000 Personas para ENTRENADORES (prefijo numérico 20000001..20001000)
INSERT INTO persona (dni, nombre, apellidos)
SELECT
    (20000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((20000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Antonio', 'Manuel', 'Jose', 'Francisco', 'Juan', 'Pedro', 'Luis', 'Miguel',
        'Angel', 'Rafael', 'Fernando', 'Alberto', 'Enrique', 'Roberto', 'Agustin', 'Vicente',
        'Gonzalo', 'Guillermo', 'Ignacio', 'Salvador', 'Cristian', 'Hector', 'Samuel', 'Cesar',
        'Ana', 'Laura', 'Cristina', 'Marta', 'Beatriz', 'Patricia', 'Rocío', 'Natalia',
        'Silvia', 'Nuria', 'Alicia', 'Sonia', 'Raquel', 'Monica', 'Pilar', 'Teresa'
    ])[((i * 9) % 40) + 1] AS nombre,
    (ARRAY[
        'Iglesias', 'Medina', 'Garrido', 'Cortes', 'Castillo', 'Santos', 'Lozano', 'Guerrero',
        'Cano', 'Prieto', 'Mendez', 'Cruz', 'Calvo', 'Gallego', 'Vidal', 'Leon',
        'Marquez', 'Herrera', 'Peña', 'Flores', 'Cabrera', 'Campos', 'Vega', 'Fuentes',
        'Carrasco', 'Diez', 'Caballero', 'Reyes', 'Nieto', 'Aguilar', 'Pascual', 'Herrero',
        'Santana', 'Lorenzo', 'Hidalgo', 'Montero', 'Ibañez', 'Gimenez', 'Ferrer', 'Duran'
    ])[((i * 13) % 40) + 1] || ' ' ||
    (ARRAY[
        'Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez',
        'Gomez', 'Martin', 'Jimenez', 'Ruiz', 'Hernandez', 'Diaz', 'Moreno', 'Muñoz',
        'Alvarez', 'Romero', 'Alonso', 'Gutierrez', 'Navarro', 'Torres', 'Dominguez', 'Vazquez',
        'Ramos', 'Gil', 'Ramirez', 'Serrano', 'Blanco', 'Molina', 'Morales', 'Suarez',
        'Ortega', 'Delgado', 'Castro', 'Ortiz', 'Rubio', 'Marin', 'Sanz', 'Nuñez'
    ])[((i * 17) % 40) + 1] AS apellidos
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;

-- 4.C) 1.000 Personas para SOCIOS EXCLUSIVOS (prefijo numérico 30000001..30001000)
INSERT INTO persona (dni, nombre, apellidos)
SELECT
    (30000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((30000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Alejandro', 'Pablo', 'Daniel', 'David', 'Adrian', 'Javier', 'Alvaro', 'Sergio',
        'Carlos', 'Marcos', 'Antonio', 'Manuel', 'Jose', 'Francisco', 'Juan', 'Pedro',
        'Luis', 'Miguel', 'Angel', 'Rafael', 'Lucia', 'Sofia', 'Martina', 'Maria',
        'Julia', 'Paula', 'Valeria', 'Emma', 'Ana', 'Laura', 'Cristina', 'Marta',
        'Beatriz', 'Patricia', 'Elena', 'Carmen', 'Sara', 'Irene', 'Claudia', 'Raquel'
    ])[((i * 11) % 40) + 1] AS nombre,
    (ARRAY[
        'Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez',
        'Gomez', 'Martin', 'Jimenez', 'Ruiz', 'Hernandez', 'Diaz', 'Moreno', 'Muñoz',
        'Alvarez', 'Romero', 'Alonso', 'Gutierrez', 'Navarro', 'Torres', 'Dominguez', 'Vazquez',
        'Ramos', 'Gil', 'Ramirez', 'Serrano', 'Blanco', 'Molina', 'Morales', 'Suarez',
        'Ortega', 'Delgado', 'Castro', 'Ortiz', 'Rubio', 'Marin', 'Sanz', 'Nuñez'
    ])[((i * 7) % 40) + 1] || ' ' ||
    (ARRAY[
        'Iglesias', 'Medina', 'Garrido', 'Cortes', 'Castillo', 'Santos', 'Lozano', 'Guerrero',
        'Cano', 'Prieto', 'Mendez', 'Cruz', 'Calvo', 'Gallego', 'Vidal', 'Leon',
        'Marquez', 'Herrera', 'Peña', 'Flores', 'Cabrera', 'Campos', 'Vega', 'Fuentes',
        'Carrasco', 'Diez', 'Caballero', 'Reyes', 'Nieto', 'Aguilar', 'Pascual', 'Herrero',
        'Santana', 'Lorenzo', 'Hidalgo', 'Montero', 'Ibañez', 'Gimenez', 'Ferrer', 'Duran'
    ])[((i * 23) % 40) + 1] AS apellidos
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;

-- 4.D) 40 Personas para DIRECTIVOS (prefijo numérico 40000001..40000040)
INSERT INTO persona (dni, nombre, apellidos)
SELECT
    (40000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((40000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Eduardo', 'Santiago', 'Joaquin', 'Esteban', 'Rodrigo', 'Arturo', 'Borja', 'Jaime',
        'Lorenzo', 'Emilio', 'Ines', 'Amparo', 'Consuelo', 'Dolores', 'Esperanza', 'Lourdes',
        'Mercedes', 'Rosario', 'Victoria', 'Yolanda'
    ])[((i - 1) % 20) + 1] AS nombre,
    (ARRAY[
        'Benitez', 'Vargas', 'Vicente', 'Saez', 'Soler', 'Parra', 'Esteban', 'Bravo',
        'Gallardo', 'Rojas', 'Pardo', 'Merino', 'Franco', 'Espinosa', 'Izquierdo', 'Lara',
        'Rivas', 'Silva', 'Casado', 'Arroyo'
    ])[((i * 3) % 20) + 1] || ' ' ||
    (ARRAY[
        'Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez',
        'Gomez', 'Martin', 'Jimenez', 'Ruiz', 'Hernandez', 'Diaz', 'Moreno', 'Muñoz',
        'Alvarez', 'Romero', 'Alonso', 'Gutierrez'
    ])[((i * 7) % 20) + 1] AS apellidos
FROM generate_series(1, 40) AS s(i)
ON CONFLICT (dni) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 5. TABLA JUGADOR (1.000 nuevos registros -> Total >= 1.010 registros)
--    Coherencia de negocio:
--    - Jugadores menores de edad (nacidos entre 2009 y 2017) tienen tutor_legal.
--    - Jugadores mayores de edad (nacidos entre 1988 y 2005) tienen tutor_legal NULL.
-- -----------------------------------------------------------------------------
INSERT INTO jugador (dni, fecha_nacimiento, posicion, tutor_legal, id_equipo)
SELECT
    (10000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((10000000 + i) % 23) + 1, 1) AS dni,
    CASE
        WHEN (i % 2 = 0) THEN (DATE '2009-01-01' + ((i * 11) % 3100))
        ELSE (DATE '1988-01-01' + ((i * 17) % 6200))
    END AS fecha_nacimiento,
    (ARRAY[
        'Portero', 'Defensa Central', 'Lateral Derecho', 'Lateral Izquierdo',
        'Mediocentro Defensivo', 'Centrocampista', 'Mediapunta',
        'Extremo Derecho', 'Extremo Izquierdo', 'Delantero Centro'
    ])[((i - 1) % 10) + 1] AS posicion,
    CASE
        WHEN (i % 2 = 0) THEN
            (ARRAY['Miguel', 'Carmen', 'Jose Luis', 'Ana Maria', 'Francisco', 'Laura', 'Carlos', 'Elena', 'Antonio', 'Isabel'])[((i * 3) % 10) + 1]
            || ' ' ||
            (ARRAY['Garcia', 'Rodriguez', 'Gonzalez', 'Fernandez', 'Lopez', 'Martinez', 'Sanchez', 'Perez', 'Gomez', 'Ruiz'])[((i * 11) % 10) + 1]
        ELSE NULL
    END AS tutor_legal,
    ((i - 1) % 50) + 1 AS id_equipo
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 6. TABLA ENTRENADOR (1.000 nuevos registros -> Total >= 1.010 registros)
--    Salarios coherentes con el nivel de titulación técnica.
-- -----------------------------------------------------------------------------
INSERT INTO entrenador (dni, titulacion, salario)
SELECT
    (20000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((20000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Nivel 3 - UEFA Pro',
        'Nivel 2 - Avanzado',
        'Nivel 1 - Basico',
        'Monitor Deportivo',
        'Grado CAFYD - Preparador Fisico',
        'Licencia UEFA A - Especialista'
    ])[((i - 1) % 6) + 1] AS titulacion,
    CASE ((i - 1) % 6)
        WHEN 0 THEN 4200.00 + ((i % 25) * 120.00) -- UEFA Pro: 4200 - 7080 €
        WHEN 1 THEN 2500.00 + ((i % 15) * 90.00)  -- Nivel 2: 2500 - 3760 €
        WHEN 2 THEN 1400.00 + ((i % 12) * 50.00)  -- Nivel 1: 1400 - 1950 €
        WHEN 3 THEN 900.00  + ((i % 10) * 40.00)  -- Monitor: 900 - 1260 €
        WHEN 4 THEN 2100.00 + ((i % 14) * 75.00)  -- CAFYD: 2100 - 3075 €
        ELSE        3100.00 + ((i % 18) * 85.00)  -- UEFA A: 3100 - 4545 €
    END AS salario
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 7. TABLA SOCIO (1.050 nuevos registros -> Total >= 1.060 registros)
--    Incluye 1.000 socios exclusivos y 50 jugadores que además son socios,
--    permitiendo verificar consultas de diferencia de conjuntos (EXCEPT).
-- -----------------------------------------------------------------------------

-- 7.A) 1.000 socios exclusivos (num_socio 3001..4000)
INSERT INTO socio (dni, num_socio)
SELECT
    (30000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((30000000 + i) % 23) + 1, 1) AS dni,
    3000 + i AS num_socio
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT DO NOTHING;

-- 7.B) 50 socios que también son jugadores (num_socio 5001..5050)
INSERT INTO socio (dni, num_socio)
SELECT
    (10000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((10000000 + i) % 23) + 1, 1) AS dni,
    5000 + i AS num_socio
FROM generate_series(1, 50) AS s(i)
ON CONFLICT DO NOTHING;


-- -----------------------------------------------------------------------------
-- 8. TABLA DIRECTIVO (Excepción justificada: 40 nuevos -> Total 50 registros)
-- -----------------------------------------------------------------------------
INSERT INTO directivo (dni, cargo, salario)
SELECT
    (40000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((40000000 + i) % 23) + 1, 1) AS dni,
    (ARRAY[
        'Vocal Junta Directiva', 'Coordinador de Cantera', 'Delegado de Instalaciones',
        'Responsable de Seguridad', 'Adjunto Tesoreria', 'Vocal Comision Deportiva',
        'Responsable Protocolo Institucional', 'Coordinador Futbol Femenino',
        'Responsable Marketing y Patrocinios', 'Delegado de Campo'
    ])[((i - 1) % 10) + 1] AS cargo,
    CASE
        WHEN (i % 5 = 0) THEN 0.00 -- Cargos honoríficos sin remuneración
        ELSE 750.00 + ((i % 15) * 180.00)
    END AS salario
FROM generate_series(1, 40) AS s(i)
ON CONFLICT (dni) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 9. TABLA ENTRENA (1.000 nuevos registros -> Total >= 1.010 registros)
--    Se asignan los entrenadores 1..850 a los 50 equipos (y 1..150 a un segundo
--    equipo en rol de coordinación/preparación), dejando 150 entrenadores
--    (851..1000) en bolsa de disponibles (sin equipo asignado).
-- -----------------------------------------------------------------------------

-- 9.A) Asignación principal de entrenadores 1..850
INSERT INTO entrena (dni_entrenador, id_equipo, rol)
SELECT
    (20000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((20000000 + i) % 23) + 1, 1) AS dni_entrenador,
    ((i - 1) % 50) + 1 AS id_equipo,
    (ARRAY[
        'Primer Entrenador', 'Segundo Entrenador', 'Preparador Fisico',
        'Entrenador Porteros', 'Analista Tactico', 'Asistente Tecnico',
        'Delegado Tecnico', 'Readaptador Deportivo'
    ])[((i - 1) % 8) + 1] AS rol
FROM generate_series(1, 850) AS s(i)
ON CONFLICT (dni_entrenador, id_equipo) DO NOTHING;

-- 9.B) Asignación de apoyo transversal para entrenadores 1..150 en un segundo equipo distinto
INSERT INTO entrena (dni_entrenador, id_equipo, rol)
SELECT
    (20000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((20000000 + i) % 23) + 1, 1) AS dni_entrenador,
    (i % 50) + 1 AS id_equipo,
    (ARRAY[
        'Coordinador Metodologico', 'Especialista Balon Parado',
        'Preparador Fisico Adjunto', 'Analista de Rendimiento',
        'Entrenador Especifico Tecnificacion'
    ])[((i - 1) % 5) + 1] AS rol
FROM generate_series(1, 150) AS s(i)
ON CONFLICT (dni_entrenador, id_equipo) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 10. TABLA CUOTA (1.500 nuevos registros -> Total >= 1.506 registros)
--     Recibos mensuales en 2024 y 2025 con estados coherentes y válidos para el
--     trigger comprobar_importe (todos los importes son > 0):
--     - Si pagada = TRUE -> fecha_pago válida dentro del mes/año correspondiente.
--     - Si pagada = FALSE -> fecha_pago IS NULL.
-- -----------------------------------------------------------------------------
INSERT INTO cuota (id_cuota, mes, "año", importe, pagada, fecha_pago, dni_jugador)
SELECT
    10 + i AS id_cuota,
    ((i - 1) % 12) + 1 AS mes,
    2024 + ((i - 1) / 750) AS "año",
    (ARRAY[15.00, 20.00, 25.00, 30.00, 35.00, 40.00, 45.00])[((i - 1) % 7) + 1] AS importe,
    (i % 4 <> 0) AS pagada,
    CASE
        WHEN (i % 4 <> 0) THEN
            make_date(
                2024 + ((i - 1) / 750),
                ((i - 1) % 12) + 1,
                ((i - 1) % 25) + 1
            )
        ELSE NULL
    END AS fecha_pago,
    (10000000 + (((i - 1) % 1000) + 1))::TEXT
        || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((10000000 + (((i - 1) % 1000) + 1)) % 23) + 1, 1) AS dni_jugador
FROM generate_series(1, 1500) AS s(i)
ON CONFLICT (id_cuota) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 11. TABLA PATROCINADOR (1.000 nuevos registros -> Total >= 1.010 registros)
-- -----------------------------------------------------------------------------
INSERT INTO patrocinador (id_patrocinador, nombre)
SELECT
    10 + i AS id_patrocinador,
    (ARRAY[
        'Grupo Empresarial', 'Construcciones', 'Clinica Deportiva', 'Automocion',
        'Supermercados', 'Seguros', 'Tecnologia', 'Hosteleria', 'Logistica', 'Energia'
    ])[((i - 1) % 10) + 1]
    || ' ' ||
    (ARRAY[
        'Alcarria', 'Henares', 'Guadalajara', 'Horche', 'Castilla',
        'Iberica', 'Central', 'Campiña', 'Siglo XXI', 'Universal'
    ])[((i * 3) % 10) + 1]
    || ' #' || i::TEXT AS nombre
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (id_patrocinador) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 12. TABLA PATROCINA (1.010 nuevos registros -> Total >= 1.018 registros)
-- -----------------------------------------------------------------------------
INSERT INTO patrocina (id_patrocinador, id_club, aporte)
SELECT
    10 + (((i - 1) % 1000) + 1) AS id_patrocinador,
    CASE
        WHEN i <= 1000 THEN ((i - 1) % 25) + 1
        ELSE (i % 25) + 1
    END AS id_club,
    ROUND((1500.00 + ((i * 137) % 85000))::NUMERIC, 2) AS aporte
FROM generate_series(1, 1010) AS s(i)
ON CONFLICT (id_patrocinador, id_club) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 13. TABLA SESION_ENTRENAMIENTO (1.000 nuevos registros -> Total >= 1.008 registros)
-- -----------------------------------------------------------------------------
INSERT INTO sesion_entrenamiento (id_sesion, dia_semana, hora_inicio, hora_fin, id_equipo, id_campo)
SELECT
    10 + i AS id_sesion,
    (ARRAY['Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo'])[((i - 1) % 7) + 1] AS dia_semana,
    (TIME '09:00:00' + (((i - 1) % 11) * INTERVAL '1 hour')) AS hora_inicio,
    (TIME '09:00:00' + (((i - 1) % 11) * INTERVAL '1 hour') + INTERVAL '90 minutes') AS hora_fin,
    ((i - 1) % 50) + 1 AS id_equipo,
    ((i - 1) % 30) + 1 AS id_campo
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (id_sesion) DO NOTHING;


-- -----------------------------------------------------------------------------
-- 14. TABLA MATERIAL (1.000 nuevos registros -> Total >= 1.008 registros)
-- -----------------------------------------------------------------------------
INSERT INTO material (id_material, tipo, cantidad, estado, id_equipo)
SELECT
    10 + i AS id_material,
    (ARRAY[
        'Balones', 'Conos', 'Peto', 'Redes', 'Pizarras',
        'Botiquin', 'Picas', 'Vallas', 'Escaleras Coordinacion', 'Porterias Moviles'
    ])[((i - 1) % 10) + 1] AS tipo,
    5 + ((i * 7) % 45) AS cantidad,
    (ARRAY['Nuevo', 'Bueno', 'Usado', 'Desgastado', 'Excelente', 'Deteriorado'])[((i - 1) % 6) + 1] AS estado,
    ((i - 1) % 50) + 1 AS id_equipo
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (id_material) DO NOTHING;

COMMIT;




--
-- Vistas e Índices (Fase 4)
--

CREATE OR REPLACE VIEW v_control_cuotas_jugadores AS
SELECT
    c.id_cuota,
    j.dni AS dni_jugador,
    p.nombre || ' ' || p.apellidos AS nombre_jugador,
    e.id_equipo,
    e.categoria AS categoria_equipo,
    cl.nombre AS seccion_club,
    c.mes,
    c."año",
    c.importe,
    c.pagada,
    CASE
        WHEN c.pagada = TRUE THEN 'Abonada'
        ELSE 'Pendiente de cobro'
    END AS estado_recibo,
    c.fecha_pago,
    COALESCE(j.tutor_legal, p.nombre || ' ' || p.apellidos) AS responsable_pago
FROM cuota c
JOIN jugador j  ON c.dni_jugador = j.dni
JOIN persona p  ON j.dni = p.dni
JOIN equipo e   ON j.id_equipo = e.id_equipo
JOIN club cl    ON e.id_club = cl.id_club;

CREATE OR REPLACE VIEW v_directorio_publico_tecnicos AS
SELECT
    p.nombre || ' ' || p.apellidos AS nombre_entrenador,
    ent.titulacion AS titulacion_deportiva,
    eq.categoria AS categoria_equipo,
    et.rol AS rol_tecnico
FROM entrenador ent
JOIN persona p  ON ent.dni = p.dni
JOIN entrena et ON ent.dni = et.dni_entrenador
JOIN equipo eq  ON et.id_equipo = eq.id_equipo;

CREATE INDEX IF NOT EXISTS idx_cuota_dni_jugador ON cuota (dni_jugador);

--
-- PostgreSQL database dump complete
--