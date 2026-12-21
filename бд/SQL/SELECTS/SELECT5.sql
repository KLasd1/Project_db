-- Рейтинг артистов по размеру гонорара внутри каждой страны:
-- присваивает место (ранг без пропусков) каждому артисту в рамках его страны с помощью DENSE_RANK().
SELECT
    a.artist_id,
    a.name AS artist_name,
    a.country,
    a.fee,
    DENSE_RANK() OVER (
        PARTITION BY a.country
        ORDER BY a.fee DESC
    ) AS place_in_country
FROM music_festival.artist a
ORDER BY a.country, place_in_country;