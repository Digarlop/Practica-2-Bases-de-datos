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