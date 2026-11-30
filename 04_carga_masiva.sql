
BEGIN;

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
        WHEN 0 THEN 4200.00 + ((i % 25) * 120.00) 
        WHEN 1 THEN 2500.00 + ((i % 15) * 90.00)  
        WHEN 2 THEN 1400.00 + ((i % 12) * 50.00)  
        WHEN 3 THEN 900.00  + ((i % 10) * 40.00)  
        WHEN 4 THEN 2100.00 + ((i % 14) * 75.00)  
        ELSE        3100.00 + ((i % 18) * 85.00)  
    END AS salario
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT (dni) DO NOTHING;

INSERT INTO socio (dni, num_socio)
SELECT
    (30000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((30000000 + i) % 23) + 1, 1) AS dni,
    3000 + i AS num_socio
FROM generate_series(1, 1000) AS s(i)
ON CONFLICT DO NOTHING;

INSERT INTO socio (dni, num_socio)
SELECT
    (10000000 + i)::TEXT || SUBSTR('TRWAGMYFPDXBNJZSQVHLCKE', ((10000000 + i) % 23) + 1, 1) AS dni,
    5000 + i AS num_socio
FROM generate_series(1, 50) AS s(i)
ON CONFLICT DO NOTHING;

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
        WHEN (i % 5 = 0) THEN 0.00 
        ELSE 750.00 + ((i % 15) * 180.00)
    END AS salario
FROM generate_series(1, 40) AS s(i)
ON CONFLICT (dni) DO NOTHING;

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

SELECT '01. club (Excepción justificada)' AS tabla, COUNT(*) AS total_registros FROM club
UNION ALL
SELECT '02. equipo (Excepción justificada)', COUNT(*) FROM equipo
UNION ALL
SELECT '03. campo (Excepción justificada)', COUNT(*) FROM campo
UNION ALL
SELECT '04. directivo (Excepción justificada)', COUNT(*) FROM directivo
UNION ALL
SELECT '05. persona', COUNT(*) FROM persona
UNION ALL
SELECT '06. jugador', COUNT(*) FROM jugador
UNION ALL
SELECT '07. entrenador', COUNT(*) FROM entrenador
UNION ALL
SELECT '08. socio', COUNT(*) FROM socio
UNION ALL
SELECT '09. entrena', COUNT(*) FROM entrena
UNION ALL
SELECT '10. cuota', COUNT(*) FROM cuota
UNION ALL
SELECT '11. patrocinador', COUNT(*) FROM patrocinador
UNION ALL
SELECT '12. patrocina', COUNT(*) FROM patrocina
UNION ALL
SELECT '13. sesion_entrenamiento', COUNT(*) FROM sesion_entrenamiento
UNION ALL
SELECT '14. material', COUNT(*) FROM material
ORDER BY tabla;
