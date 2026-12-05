SELECT
    sh.shift_id,
    sh.stage_id,
    COUNT(es.employee_id) AS people_cnt,
    DENSE_RANK() OVER (ORDER BY COUNT(es.employee_id) DESC) AS load_rank
FROM music_festival.shift sh
LEFT JOIN music_festival.employee_shift es
    ON sh.shift_id = es.shift_id
GROUP BY sh.shift_id, sh.stage_id
ORDER BY load_rank, sh.shift_id;