-- Формирование расписания выступлений по сценам: выводит артистов, время начала и гонорар,
-- нумеруя порядок выступлений на каждой отдельной сцене с помощью оконной функции ROW_NUMBER().
SELECT
    s.name AS stage_name,
    p.performance_id,
    a.name AS artist_name,
    p.start_dttm,
    p.fee,
    ROW_NUMBER() OVER (
        PARTITION BY s.stage_id
        ORDER BY p.start_dttm, p.performance_id
    ) AS num_on_stage
FROM music_festival.performance p
JOIN music_festival.artist a
    ON p.artist_id = a.artist_id
JOIN music_festival.stage s
    ON p.stage_id = s.stage_id
ORDER BY s.stage_id, num_on_stage;