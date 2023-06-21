SELECT 
    usu.nome_pessoa_usuaria AS pessoa_usuaria,
    CASE
        WHEN MAX(YEAR(his.data_reproducao)) > 2020 THEN 'Ativa'
        ELSE 'Inativa'
    END AS status_pessoa_usuaria
FROM 
    SpotifyClone.usuario AS usu
    INNER JOIN SpotifyClone.historico AS his
        ON his.pessoa_usuaria_id = usu.pessoa_usuaria_id
        GROUP BY usu.pessoa_usuaria_id
        ORDER BY usu.nome_pessoa_usuaria;
