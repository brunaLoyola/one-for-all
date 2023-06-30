SELECT 
    COUNT(his.pessoa_usuaria_id) AS musicas_no_historico
FROM 
    SpotifyClone.historico AS his
  WHERE pessoa_usuaria_id = 1