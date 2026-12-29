-- Индексы для БД «Музыкальный фестиваль» (PostgreSQL)
-- Создавать после выполнения create_tables.sql.
-- Индексы PRIMARY KEY и UNIQUE отдельно не дублируются:
-- PostgreSQL уже создаёт для них уникальные B-Tree индексы.

-- 1. Поиск и сортировка артистов по стране и гонорару (SELECT5).
CREATE INDEX IF NOT EXISTS idx_artist_country_fee
    ON music_festival.artist (country, fee DESC);

-- 2. Поиск артистов с гонораром выше среднего и сортировка по гонорару (SELECT6).
CREATE INDEX IF NOT EXISTS idx_artist_fee
    ON music_festival.artist (fee DESC);

-- 3. Обратный поиск артистов по жанру и подсчёт артистов в жанрах (SELECT8).
-- PK (artist_id, genre_id) уже обслуживает поиск по artist_id,
-- но не является подходящим индексом для поиска по genre_id.
CREATE INDEX IF NOT EXISTS idx_artist_genre_genre_artist
    ON music_festival.artist_genre (genre_id, artist_id);

-- 4. Соединение выступлений с артистами (SELECT9).
CREATE INDEX IF NOT EXISTS idx_performance_artist
    ON music_festival.performance (artist_id);

-- 5. Вывод расписания по сценам с сортировкой по времени начала (SELECT9).
CREATE INDEX IF NOT EXISTS idx_performance_stage_start
    ON music_festival.performance (stage_id, start_dttm, performance_id);

-- 6. Подсчёт проданных билетов по категориям (SELECT1).
-- Частичный индекс хранит только проданные билеты; price_id включён
-- для последующего соединения с price_history.
CREATE INDEX IF NOT EXISTS idx_ticket_sold_category
    ON music_festival.ticket (category_id)
    INCLUDE (price_id)
    WHERE status = 'sold';

-- 7. Анализ динамики продаж по дням (SELECT2).
-- Частичный индекс не содержит билеты, которые не относятся к продажам
-- или не имеют времени продажи.
CREATE INDEX IF NOT EXISTS idx_ticket_sold_datetime
    ON music_festival.ticket (sold_dttm)
    WHERE status = 'sold' AND sold_dttm IS NOT NULL;

-- 8. Соединение билетов с историей цен (SELECT3, SELECT4).
-- Полный индекс также полезен PostgreSQL при проверке внешнего ключа price_id.
CREATE INDEX IF NOT EXISTS idx_ticket_price
    ON music_festival.ticket (price_id);

-- 9. Сортировка и отбор версий контрактов по сумме (SELECT10, SELECT11).
CREATE INDEX IF NOT EXISTS idx_contract_version_amount
    ON music_festival.contract_version (amount DESC);

-- 10. Подсчёт оборудования каждого подрядчика (SELECT13).
CREATE INDEX IF NOT EXISTS idx_equipment_contractor
    ON music_festival.equipment (contractor_id);

-- 11. Подсчёт назначенных смен для каждого сотрудника (SELECT14).
-- PK (shift_id, employee_id) не оптимален для поиска по employee_id.
CREATE INDEX IF NOT EXISTS idx_employee_shift_employee
    ON music_festival.employee_shift (employee_id, shift_id);

-- 12. Соединение спонсоров со спонсорскими договорами (SELECT10).
CREATE INDEX IF NOT EXISTS idx_sponsorship_sponsor
    ON music_festival.sponsorship (sponsor_id);
