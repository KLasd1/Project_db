-- Поиск дорогих билетов: выводит все проданные билеты, цена которых превышает
-- среднюю стоимость проданного билета по всему фестивалю (используется скалярный подзапрос в WHERE).
SELECT
    t.ticket_id,
    t.category_id,
    t.status,
    ph.price
FROM music_festival.ticket t
JOIN music_festival.price_history ph
    ON t.price_id = ph.price_id
WHERE t.status = 'sold'
  AND ph.price > (
      SELECT AVG(ph2.price)
      FROM music_festival.ticket t2
      JOIN music_festival.price_history ph2
          ON t2.price_id = ph2.price_id
      WHERE t2.status = 'sold'
  )
ORDER BY ph.price DESC;