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


