SELECT
 alb.album AS album,
 COUNT(fav.cancoes_id) AS favoritadas
FROM SpotifyClone.album AS alb
INNER JOIN  SpotifyClone.cancoes AS can
ON can.album_id = alb.album_id
INNER JOIN SpotifyClone.cancoes_favoritas AS fav 
ON fav.cancoes_id = can.cancoes_id
GROUP BY alb.album
ORDER BY favoritadas DESC, album LIMIT 3;