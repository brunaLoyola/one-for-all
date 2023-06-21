SELECT 
    usu.nome_pessoa_usuaria AS pessoa_usuaria,
    COUNT(DISTINCT his.cancoes_id) AS musicas_ouvidas, 
    ROUND(SUM(can.duracao_segundos) / 60, 2) AS total_minutos
FROM 
    SpotifyClone.usuario AS usu
    INNER JOIN SpotifyClone.historico AS his
        ON his.pessoa_usuaria_id = usu.pessoa_usuaria_id
    INNER JOIN SpotifyClone.cancoes AS can
        ON can.cancoes_id = his.cancoes_id
        GROUP BY pessoa_usuaria
        ORDER BY pessoa_usuaria;
