-- Сравнение цены каждого проданного билета с предыдущим билетом (по порядку ticket_id):
-- использует оконную функцию LAG() для получения цены предыдущего билета и вычисляет разницу.
SELECT
    t.ticket_id,
    t.category_id,
    ph.price,
    LAG(ph.price) OVER (ORDER BY t.ticket_id) AS prev_price,
    ph.price - LAG(ph.price) OVER (ORDER BY t.ticket_id) AS diff_with_prev
FROM music_festival.ticket t
JOIN music_festival.price_history ph
    ON t.price_id = ph.price_id
WHERE t.status = 'sold'
ORDER BY t.ticket_id;