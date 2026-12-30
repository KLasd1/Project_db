-- расписание выступлений с названиями сцен и артистов
CREATE VIEW music_festival.v_schedule AS
SELECT
    p.performance_id,
    s.name AS stage_name,
    s.location,
    a.name AS artist_name,
    p.start_dttm,
    p.end_dttm,
    p.fee
FROM music_festival.performance p
JOIN music_festival.stage s
    ON s.stage_id = p.stage_id
JOIN music_festival.artist a
    ON a.artist_id = p.artist_id;