SELECT 
    can.cancoes AS cancao,
    COUNT(his.cancoes_id) AS reproducoes
FROM 
    SpotifyClone.cancoes AS can
    INNER JOIN SpotifyClone.historico AS his
        ON his.cancoes_id = can.cancoes_id
        GROUP BY his.cancoes_id
        ORDER BY reproducoes DESC, cancao ASC
        LIMIT 2;
