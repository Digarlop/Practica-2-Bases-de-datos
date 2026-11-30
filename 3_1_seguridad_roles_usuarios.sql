-- Dos perfiles con permisos diferentes para el club.
-- Este archivo se ejecuta con la cuenta administradora.
-- Las contraseñas son iniciales; fuera de este entorno habría que cambiarlas.
CREATE ROLE rol_administracion;
CREATE ROLE rol_entrenador;

-- Administración puede consultar y actualizar cuotas, pero no borrarlas.
GRANT SELECT, UPDATE, DELETE ON cuota TO rol_administracion;
REVOKE DELETE ON cuota FROM rol_administracion;

-- El entrenador organiza sesiones y consulta equipos y campos.
-- No puede borrar entrenamientos.
GRANT SELECT, INSERT, UPDATE, DELETE
ON sesion_entrenamiento TO rol_entrenador;
REVOKE DELETE ON sesion_entrenamiento FROM rol_entrenador;
GRANT SELECT ON equipo, campo TO rol_entrenador;

CREATE USER usuario_administracion WITH PASSWORD 'AdminClub_Horche_2026!';
CREATE USER usuario_entrenador WITH PASSWORD 'Entrenador_Horche_2026!';

GRANT rol_administracion TO usuario_administracion;
GRANT rol_entrenador TO usuario_entrenador;
