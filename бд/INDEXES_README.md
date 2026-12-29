# Индексы БД «Музыкальный фестиваль»

Файл `SQL/indexes.sql` содержит дополнительные индексы PostgreSQL. Запускается после `SQL/create_tables.sql`.

## Обоснование выбора

| Индекс | Атрибуты | Тип | Для каких операций |
|---|---|---|---|
| `idx_artist_country_fee` | `artist(country, fee DESC)` | B-Tree составной | `SELECT5`: группировка/сортировка артистов по стране и гонорару |
| `idx_artist_fee` | `artist(fee DESC)` | B-Tree | `SELECT6`: сравнение гонорара с порогом и сортировка |
| `idx_artist_genre_genre_artist` | `artist_genre(genre_id, artist_id)` | B-Tree составной | `SELECT8`: поиск артистов по жанру; обратное направление M:N |
| `idx_performance_artist` | `performance(artist_id)` | B-Tree | `SELECT9`: соединение выступлений с артистами |
| `idx_performance_stage_start` | `performance(stage_id, start_dttm, performance_id)` | B-Tree составной | `SELECT9`: расписание по сцене в хронологическом порядке |
| `idx_ticket_sold_category` | `ticket(category_id) INCLUDE(price_id) WHERE status='sold'` | Частичный B-Tree, покрывающий | `SELECT1`: только проданные билеты по категориям и доступ к `price_id` |
| `idx_ticket_sold_datetime` | `ticket(sold_dttm) WHERE status='sold' AND sold_dttm IS NOT NULL` | Частичный B-Tree | `SELECT2`: выборка продаж с датой и упорядочивание по времени |
| `idx_ticket_price` | `ticket(price_id)` | B-Tree | `SELECT3`, `SELECT4`: соединение с историей цен; также проверка внешнего ключа |
| `idx_contract_version_amount` | `contract_version(amount DESC)` | B-Tree | `SELECT10`, `SELECT11`: сортировка и диапазонный отбор по сумме |
| `idx_equipment_contractor` | `equipment(contractor_id)` | B-Tree | `SELECT13`: группировка оборудования по подрядчикам |
| `idx_employee_shift_employee` | `employee_shift(employee_id, shift_id)` | B-Tree составной | `SELECT14`: поиск назначений по сотруднику |
| `idx_sponsorship_sponsor` | `sponsorship(sponsor_id)` | B-Tree | `SELECT10`: соединение спонсоров и спонсорств |

## Почему не добавлены индексы на все поля

Первичные ключи и ограничения `UNIQUE` уже создают индексы PostgreSQL. Поэтому повторно индексировать `artist_id`, `performance_id`, `ticket_id` и другие первичные ключи, а также поля уникальных ограничений не требуется. Например, `ticket_category(performance_id, name)` и `price_history(category_id, valid_from)` уже имеют уникальные составные индексы, ведущие атрибуты которых подходят для поиска по `performance_id` и `category_id`.

Не создавался отдельный индекс только по `ticket.status`: значений статуса мало, поэтому селективность низкая. Вместо него используются частичные индексы для наиболее востребованного состояния `status = 'sold'`.

Индексы ускоряют чтение, поиск, сортировку и соединения, но занимают место и увеличивают стоимость `INSERT`, `UPDATE` и `DELETE`. Поэтому добавлены индексы под конкретные запросы и внешние ключи, а не на каждый столбец.

## Проверка

После создания индексов можно проверить планы запросов:

```sql
EXPLAIN ANALYZE
SELECT ...
```

Сравнивать следует план и время выполнения до и после создания индексов на достаточно большом наборе данных. На маленьких учебных таблицах PostgreSQL может выбрать `Seq Scan`, поскольку последовательное чтение небольшой таблицы дешевле использования индекса. Это не означает, что индекс создан неправильно.
