-- смотрим историю цен категории №1 ДО изменения
SELECT * FROM music_festival.price_history WHERE category_id = 1 ORDER BY price_id;

--меняем базовую цену категории №1 на 3500.00 (срабатывает триггер)
UPDATE music_festival.ticket_category
SET base_price = 3500.00
WHERE category_id = 1;

--смотрим историю цен категории №1 ПОСЛЕ изменения (появилась новая версия с valid_to = NULL)
SELECT * FROM music_festival.price_history WHERE category_id = 1 ORDER BY price_id;