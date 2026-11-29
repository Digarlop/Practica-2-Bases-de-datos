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