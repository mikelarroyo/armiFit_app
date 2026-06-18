-- Usuarios (entrenador + clientes)
CREATE TABLE IF NOT EXISTS usuarios (
  id          SERIAL PRIMARY KEY,
  nombre      VARCHAR(100) NOT NULL,
  email       VARCHAR(150) UNIQUE NOT NULL,
  password    VARCHAR(255) NOT NULL,
  rol         VARCHAR(20) NOT NULL DEFAULT 'cliente', -- 'entrenador' | 'cliente'
  activo      BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en   TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Relación entrenador → clientes
CREATE TABLE IF NOT EXISTS entrenador_clientes (
  entrenador_id INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
  cliente_id    INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
  desde         TIMESTAMP NOT NULL DEFAULT NOW(),
  PRIMARY KEY (entrenador_id, cliente_id)
);

-- Planes de entrenamiento
CREATE TABLE IF NOT EXISTS planes (
  id            SERIAL PRIMARY KEY,
  entrenador_id INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
  cliente_id    INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
  nombre        VARCHAR(150) NOT NULL,
  descripcion   TEXT,
  activo        BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en     TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Días dentro de un plan
CREATE TABLE IF NOT EXISTS dias (
  id          SERIAL PRIMARY KEY,
  plan_id     INTEGER REFERENCES planes(id) ON DELETE CASCADE,
  nombre      VARCHAR(100) NOT NULL,
  orden       INTEGER NOT NULL DEFAULT 0
);

-- Ejercicios dentro de un día
CREATE TABLE IF NOT EXISTS ejercicios (
  id            SERIAL PRIMARY KEY,
  dia_id        INTEGER REFERENCES dias(id) ON DELETE CASCADE,
  nombre        VARCHAR(150) NOT NULL,
  series        INTEGER,
  reps          VARCHAR(50),  -- puede ser '8-10' o 'AMRAP'
  peso_kg       NUMERIC(6,2),
  youtube_id    VARCHAR(20),  -- ID del vídeo de YouTube
  notas         TEXT,
  orden         INTEGER NOT NULL DEFAULT 0
);

-- Sesiones completadas por el cliente
CREATE TABLE IF NOT EXISTS sesiones (
  id          SERIAL PRIMARY KEY,
  dia_id      INTEGER REFERENCES dias(id) ON DELETE CASCADE,
  cliente_id  INTEGER REFERENCES usuarios(id) ON DELETE CASCADE,
  fecha       TIMESTAMP NOT NULL DEFAULT NOW(),
  duracion_seg INTEGER,
  notas       TEXT
);

-- Sets registrados en cada sesión
CREATE TABLE IF NOT EXISTS sets_log (
  id            SERIAL PRIMARY KEY,
  sesion_id     INTEGER REFERENCES sesiones(id) ON DELETE CASCADE,
  ejercicio_id  INTEGER REFERENCES ejercicios(id) ON DELETE CASCADE,
  num_set       INTEGER NOT NULL,
  peso_kg       NUMERIC(6,2),
  reps_reales   INTEGER,
  rpe           INTEGER  -- esfuerzo percibido 1-10
);
