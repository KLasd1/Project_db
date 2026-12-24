-- Подсчет количества единиц оборудования по каждому подрядчику:
-- использует LEFT JOIN, чтобы включить в отчет всех подрядчиков (даже без предоставленного оборудования), и GROUP BY.
SELECT
    c.contractor_id,
    c.name AS contractor_name,
    COUNT(eq.equipment_id) AS equipment_cnt
FROM music_festival.contractor c
LEFT JOIN music_festival.equipment eq
    ON c.contractor_id = eq.contractor_id
GROUP BY c.contractor_id, c.name
ORDER BY equipment_cnt DESC, c.contractor_id;