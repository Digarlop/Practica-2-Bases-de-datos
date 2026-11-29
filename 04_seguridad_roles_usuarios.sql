-- 3. SEGURIDAD: dos perfiles de acceso del club de futbol.
-- Ejecutar con la cuenta administradora de PostgreSQL.
-- Contraseñas iniciales para el entorno de pruebas; cambiarlas en uso real.
CREATE ROLE rol_administracion;
CREATE ROLE rol_entrenador;

-- Administracion del club: gestiona las cuotas sin poder eliminarlas.
GRANT SELECT, UPDATE, DELETE ON cuota TO rol_administracion;
REVOKE DELETE ON cuota FROM rol_administracion;

-- Entrenador: organiza sesiones, pero no puede borrarlas.
GRANT SELECT, INSERT, UPDATE, DELETE
ON sesion_entrenamiento TO rol_entrenador;
REVOKE DELETE ON sesion_entrenamiento FROM rol_entrenador;
GRANT SELECT ON equipo, campo TO rol_entrenador;

CREATE USER usuario_administracion WITH PASSWORD 'AdminClub_Horche_2026!';
CREATE USER usuario_entrenador WITH PASSWORD 'Entrenador_Horche_2026!';

GRANT rol_administracion TO usuario_administracion;
GRANT rol_entrenador TO usuario_entrenador;
