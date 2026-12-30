-- сколько смен у каждого сотрудника (включая тех у кого 0)
CREATE VIEW music_festival.v_employee_shifts_cnt AS
SELECT
    e.employee_id,
    e.full_name,
    e.position,
    COUNT(es.shift_id) AS shifts_cnt
FROM music_festival.employee e
LEFT JOIN music_festival.employee_shift es
    ON es.employee_id = e.employee_id
GROUP BY e.employee_id, e.full_name, e.position;