-- Тестовые данные для проекта «Бокс-таймер» (13 строк)

SET client_encoding = 'UTF8';

INSERT INTO workout_types (name) VALUES
    ('Бокс'),
    ('Скакалка');

INSERT INTO workout_profiles (type_id, title, rounds_count, work_seconds, rest_seconds, is_preset) VALUES
    (1, 'Бокс 3×3 (Классика)',     3,  180, 60, true),
    (1, 'Любительский спарринг',   4,  120, 60, true),
    (2, 'Скакалка 10×2',           10, 120, 30, true),
    (1, 'Моя вечерняя тренировка', 5,  180, 45, false),
    (2, 'Разминка на скакалке',    3,  90,  30, false);

INSERT INTO workout_history (profile_id, completed_rounds, finished_at) VALUES
    (1, 3,  now() - interval '4 days'),
    (3, 10, now() - interval '3 days'),
    (4, 5,  now() - interval '2 days'),
    (1, 2,  now() - interval '1 day'),
    (2, 4,  now() - interval '6 hours'),
    (5, 3,  now() - interval '1 hour');

-- Проверка: должно получиться 2 типа, 5 профилей, 6 записей истории
SELECT (SELECT count(*) FROM workout_types)    AS workout_types,
       (SELECT count(*) FROM workout_profiles) AS workout_profiles,
       (SELECT count(*) FROM workout_history)  AS workout_history;
