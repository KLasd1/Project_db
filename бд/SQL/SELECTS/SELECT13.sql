SELECT
    c.contractor_id,
    c.name AS contractor_name,
    COUNT(eq.equipment_id) AS equipment_cnt
FROM music_festival.contractor c
LEFT JOIN music_festival.equipment eq
    ON c.contractor_id = eq.contractor_id
GROUP BY c.contractor_id, c.name
ORDER BY equipment_cnt DESC, c.contractor_id;