-- проданные билеты, обновляемое вью чтобы случайно не засунуть сюда не проданный билет
CREATE VIEW music_festival.v_sold_tickets AS
SELECT
    ticket_id,
    category_id,
    price_id,
    seat_number,
    sold_dttm,
    status
FROM music_festival.ticket
WHERE status = 'sold'
WITH CHECK OPTION;