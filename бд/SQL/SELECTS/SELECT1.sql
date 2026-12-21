-- Анализ продаж билетов по категориям: подсчитывает количество проданных билетов,
-- общую выручку и процентную долю каждой категории в общей выручке фестиваля.
-- Использует LEFT JOIN для учета всех категорий (даже без продаж) и оконную функцию для расчета доли.
SELECT
    tc.category_id,
    tc.name AS category_name,
    COUNT(t.ticket_id) AS sold_tickets_count,
    COALESCE(SUM(ph.price), 0) AS category_revenue,
    ROUND(
        100.0 * COALESCE(SUM(ph.price), 0)
        / NULLIF(SUM(COALESCE(SUM(ph.price), 0)) OVER (), 0),
        2
    ) AS revenue_share_pct
FROM music_festival.ticket_category tc
LEFT JOIN music_festival.ticket t
    ON tc.category_id = t.category_id
   AND t.status = 'sold'
LEFT JOIN music_festival.price_history ph
    ON t.price_id = ph.price_id
GROUP BY tc.category_id, tc.name
ORDER BY category_revenue DESC;