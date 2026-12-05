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