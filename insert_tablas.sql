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