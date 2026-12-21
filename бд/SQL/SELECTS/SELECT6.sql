-- Выборка высокооплачиваемых артистов: выводит список артистов,
-- чей гонорар выше среднего гонорара всех артистов фестиваля (через подзапрос в WHERE).
SELECT
    artist_id,
    name,
    country,
    fee
FROM music_festival.artist
WHERE fee > (
    SELECT AVG(fee)
    FROM music_festival.artist
)
ORDER BY fee DESC;