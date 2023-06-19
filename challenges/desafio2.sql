SELECT 
    COUNT(DISTINCT can.cancoes_id) AS cancoes,
    COUNT(DISTINCT art.artista_id) AS artistas, 
    COUNT(DISTINCT alb.album_id) AS albuns
FROM 
    SpotifyClone.cancoes AS can
    INNER JOIN SpotifyClone.album AS alb
        ON can.album_id = alb.album_id
    INNER JOIN SpotifyClone.artista AS art
        ON art.artista_id = alb.artista_id;
