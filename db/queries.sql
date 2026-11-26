-- 1. Экран «Настройка тренировки / Пресеты» (screen-1 и screen-3):
-- получить список готовых пресетов с названием типа тренировки
SELECT p.id,
       t.name AS workout_type,
       p.title,
       p.rounds_count,
       p.work_seconds,
       p.rest_seconds
FROM workout_profiles p
JOIN workout_types t ON p.type_id = t.id
WHERE p.is_preset = true
ORDER BY p.id;

-- 2. Экран «Таймер» (screen-2):
-- загрузить параметры выбранного профиля перед стартом отсчёта (например, id = 1)
SELECT title,
       rounds_count,
       work_seconds,
       rest_seconds
FROM workout_profiles
WHERE id = 1;

-- 3. Экран «Профили и история» (screen-3):
-- вывести историю завершённых тренировок от новых к старым
SELECT h.id,
       t.name AS workout_type,
       p.title AS profile_name,
       h.completed_rounds,
       p.rounds_count AS planned_rounds,
       h.finished_at
FROM workout_history h
JOIN workout_profiles p ON h.profile_id = p.id
JOIN workout_types t ON p.type_id = t.id
ORDER BY h.finished_at DESC;
