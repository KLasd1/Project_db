CREATE OR REPLACE FUNCTION music_festival.trg_version_ticket_price() 
RETURNS trigger 
LANGUAGE plpgsql 
AS $$
DECLARE
    v_next_price_id INT;
BEGIN
    -- проверяем, что цена изменилась
    IF NEW.base_price IS DISTINCT FROM OLD.base_price THEN
        -- если за сегодняшнюю дату версия уже создавалась, просто обновляем её цену
        IF EXISTS (
            SELECT 1
            FROM music_festival.price_history
            WHERE category_id = NEW.category_id
              AND valid_from = CURRENT_DATE
        ) THEN
            UPDATE music_festival.price_history
            SET price = NEW.base_price
            WHERE category_id = NEW.category_id
              AND valid_from = CURRENT_DATE;
        ELSE
            -- закрываем предыдущую актуальную версию (ставим дату окончания valid_to)
            UPDATE music_festival.price_history
            SET valid_to = CURRENT_DATE
            WHERE category_id = NEW.category_id
              AND valid_to IS NULL;

            -- находим следующий свободный ID для новой записи
            SELECT COALESCE(MAX(price_id), 0) + 1
            INTO v_next_price_id
            FROM music_festival.price_history;

            -- добавляем новую актуальную версию цены (при этом valid_to = NULL)
            INSERT INTO music_festival.price_history (price_id, category_id, price, valid_from, valid_to)
            VALUES (v_next_price_id, NEW.category_id, NEW.base_price, CURRENT_DATE, NULL);
        END IF;
    END IF;
    RETURN NEW;
END;
$$;

--триггер на таблицу категорий билетов

CREATE TRIGGER trg_ticket_category_version_price 
AFTER UPDATE 
ON music_festival.ticket_category
FOR EACH ROW 
EXECUTE FUNCTION music_festival.trg_version_ticket_price();
