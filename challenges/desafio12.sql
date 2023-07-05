SELECT art.artista AS artista,
 CASE
	WHEN COUNT(fav.cancoes_id) > 4 THEN 'A'
    WHEN COUNT(fav.cancoes_id) IN (3, 4) THEN 'B'
    WHEN COUNT(fav.cancoes_id) IN (1, 2) THEN 'C'
    ELSE '-'
    END as ranking
FROM SpotifyClone.artista AS art
LEFT JOIN SpotifyClone.album AS alb 
    ON alb.artista_id = art.artista_id
LEFT JOIN SpotifyClone.cancoes AS can 
    ON can.album_id = alb.album_id
LEFT JOIN SpotifyClone.cancoes_favoritas AS fav 
    ON fav.cancoes_id = can.cancoes_id
GROUP BY artista
ORDER BY COUNT(fav.cancoes_id) DESC, artista;
