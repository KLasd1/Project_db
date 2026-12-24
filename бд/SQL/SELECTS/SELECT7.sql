-- Получение списка всех артистов и их музыкальных жанров (связь многие-ко-многим):
-- использует LEFT JOIN, чтобы отобразить в том числе артистов без привязанного жанра.
SELECT
    a.artist_id,
    a.name AS artist_name,
    g.name AS genre_name
FROM music_festival.artist a
LEFT JOIN music_festival.artist_genre ag
    ON a.artist_id = ag.artist_id
LEFT JOIN music_festival.genre g
    ON ag.genre_id = g.genre_id
ORDER BY a.artist_id;