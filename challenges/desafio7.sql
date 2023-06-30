SELECT 
    art.artista AS artista,
    alb.album AS album,
    COUNT(seg.pessoa_usuaria_id) AS pessoas_seguidoras
FROM 
    SpotifyClone.artista AS art
    INNER JOIN SpotifyClone.album AS alb
        ON art.artista_id = alb.artista_id
    INNER JOIN SpotifyClone.seguir AS seg
        ON art.artista_id = seg.artista_id
        GROUP BY artista, album
        ORDER BY pessoas_seguidoras DESC, artista, album;