SELECT
    e.employee_id,
    e.full_name,
    COUNT(es.shift_id) AS shifts_cnt,
    ROUND(AVG(COUNT(es.shift_id)) OVER (), 2) AS avg_shifts
FROM music_festival.employee e
LEFT JOIN music_festival.employee_shift es
    ON e.employee_id = es.employee_id
GROUP BY e.employee_id, e.full_name
ORDER BY shifts_cnt DESC, e.employee_id;