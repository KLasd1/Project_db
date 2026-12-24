-- Динамика продаж билетов по дням: выводит количество проданных билетов и выручку за каждый день,
-- а также рассчитывает накопительный итог выручки (running total) с помощью оконной функции.
SELECT
    DATE(t.sold_dttm) AS sale_day,
    COUNT(t.ticket_id) AS sold_cnt,
    SUM(ph.price) AS day_sum,
    SUM(SUM(ph.price)) OVER (ORDER BY DATE(t.sold_dttm)) AS running_total
FROM music_festival.ticket t
JOIN music_festival.price_history ph
    ON t.price_id = ph.price_id
WHERE t.status = 'sold'
  AND t.sold_dttm IS NOT NULL
GROUP BY DATE(t.sold_dttm)
ORDER BY sale_day;