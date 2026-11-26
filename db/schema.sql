-- Схема базы данных для проекта «Бокс-таймер и таймер для прыжков на скакалке»
-- Выполнять в базе teamproject_sql (НЕ в teamproject!).

SET client_encoding = 'UTF8';

DROP TABLE IF EXISTS workout_history, workout_profiles, workout_types CASCADE;

CREATE TABLE workout_types (
    id   integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name varchar(50) NOT NULL UNIQUE
);

CREATE TABLE workout_profiles (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    type_id      integer NOT NULL REFERENCES workout_types(id) ON DELETE RESTRICT,
    title        varchar(100) NOT NULL UNIQUE,
    rounds_count integer NOT NULL CHECK (rounds_count BETWEEN 1 AND 99),
    work_seconds integer NOT NULL CHECK (work_seconds > 0),
    rest_seconds integer NOT NULL CHECK (rest_seconds >= 0),
    is_preset    boolean NOT NULL DEFAULT false
);

CREATE TABLE workout_history (
    id               integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    profile_id       integer NOT NULL REFERENCES workout_profiles(id) ON DELETE CASCADE,
    completed_rounds integer NOT NULL CHECK (completed_rounds > 0),
    finished_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX ix_workout_profiles_type ON workout_profiles (type_id);
CREATE INDEX ix_workout_history_profile ON workout_history (profile_id);
