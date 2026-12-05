SELECT
    g.genre_id,
    g.name AS genre_name,
    COUNT(ag.artist_id) AS artists_cnt
FROM music_festival.genre g
LEFT JOIN music_festival.artist_genre ag
    ON g.genre_id = ag.genre_id
GROUP BY g.genre_id, g.name
ORDER BY artists_cnt DESC, g.name;