CREATE TABLE IF NOT EXISTS SpotifyClone.cancoes_favoritas (
  pessoa_usuaria_id INT ,
  cancoes_id INT,
  PRIMARY KEY (pessoa_usuaria_id, cancoes_id),
    FOREIGN KEY (pessoa_usuaria_id) REFERENCES SpotifyClone.usuario (pessoa_usuaria_id),
    FOREIGN KEY (cancoes_id) REFERENCES SpotifyClone.cancoes (cancoes_id)
    )
ENGINE = InnoDB;

INSERT INTO SpotifyClone.cancoes_favoritas (pessoa_usuaria_id, cancoes_id) VALUES 
  (1, 3),
  (1, 6),
  (1, 10),
  (2, 4),
  (3, 1),
  (3, 3),
  (4, 7),
  (4, 4),
  (5, 10),
  (5, 2),
  (8, 4),
  (9, 7),
  (10, 3);