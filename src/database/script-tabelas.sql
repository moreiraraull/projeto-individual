CREATE DATABASE noiseforge;

USE noiseforge;

-- Tabela usuário

CREATE TABLE usuario (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(50),
	email VARCHAR(50) NOT NULL UNIQUE,
	senha VARCHAR(50) NOT NULL
);

-- Tabela música
CREATE TABLE musica (
	id INT PRIMARY KEY AUTO_INCREMENT,
    id_spotify VARCHAR(100) UNIQUE, -- Cada ID de música do spotify é unico
    titulo VARCHAR(100),
    artista VARCHAR(100),
    album VARCHAR(100),
    capa_url VARCHAR(255) -- Salvar a URL da capa
);

-- Tabela intermediária Músicas x Usuário
CREATE TABLE repertorio (
	id INT AUTO_INCREMENT,
    fk_usuario INT,
    FOREIGN KEY (fk_usuario) REFERENCES usuario(id),
    fk_musica INT,
    FOREIGN KEY (fk_musica) REFERENCES musica(id),
    PRIMARY KEY  (id, fk_usuario),
    instrumento VARCHAR(45),
    progresso TINYINT DEFAULT 1,
    CONSTRAINT chkProgresso CHECK(progresso IN (1, 2, 3)),
    data_inserido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

/*
	CRIAÇÃO USUÁRIO DA API

CREATE USER 'user_insert'@'localhost' IDENTIFIED BY 'urubu100';

GRANT INSERT ON noiseforge.* TO 'user_insert'@'localhost';

GRANT SELECT ON noiseforge.* TO 'user_insert'@'localhost';

GRANT UPDATE ON noiseforge.* TO 'user_insert'@'localhost';

GRANT DELETE ON noiseforge.* TO 'user_insert'@'localhost';
*/

SELECT * FROM usuario;

-- DROP DATABASE noiseforge;

SELECT * FROM musica;

-- Mostrar o repertório do nome, instrumento e música
SELECT nome,
r.instrumento,
m.titulo AS musica
FROM usuario
JOIN repertorio as r
ON r.fk_usuario = usuario.id
JOIN musica AS m
ON m.id = r.fk_musica;

-- SELECT DO MODEL DE CARDS
CREATE VIEW vw_repertorio_usuario AS
SELECT 
r.fk_usuario, -- Ver o id do usuário
m.titulo,
m.artista,
m.album,
m.capa_url,
r.instrumento,
r.progresso,
r.id
FROM repertorio as r
JOIN musica AS m
ON m.id = r.fk_musica;

-- TESTANDO A VIEW (que está no model)
SELECT *
FROM vw_repertorio_usuario
WHERE fk_usuario = 1;

-- SELECTS DAS KPIs
-- PARA APRENDER
SELECT 
COUNT(progresso) AS 'qtd_aprender'
FROM repertorio
WHERE progresso = 1 AND
fk_usuario = 1;

-- APRENDENDO
SELECT 
COUNT(progresso) AS 'qtd_aprendendo'
FROM repertorio
WHERE progresso = 2 AND
fk_usuario = 1;

-- DOMINADO
SELECT 
COUNT(progresso) AS 'qtd_dominado'
FROM repertorio
WHERE progresso = 3 AND
fk_usuario = 1;

-- SELECT QUANTIDADE DE MÚSICAS POR INSTRUMENTO
SELECT
instrumento,
COUNT(fk_musica) AS 'qtd_musicas'
FROM repertorio
WHERE fk_usuario = 1
GROUP BY instrumento;

-- VIEW E SELECT TEMPO PARA APRENDER AS MÚSICAS
CREATE OR REPLACE VIEW vw_tempo_aprender AS
SELECT r.fk_usuario,
m.titulo,
r.instrumento,
r.data_inserido,
r.data_atualizacao,
TIMESTAMPDIFF(DAY, r.data_inserido, r.data_atualizacao) AS dias_para_aprender
FROM repertorio AS r
JOIN musica AS m ON m.id = r.fk_musica
WHERE r.progresso = 3
AND r.data_inserido <> r.data_atualizacao; -- ignora músicas já cadastradas como "Dominado"

-- SELECT TEMPO PARA APRENDER
SELECT
titulo,
instrumento,
data_inserido,
data_atualizacao,
dias_para_aprender
FROM vw_tempo_aprender
WHERE fk_usuario = 1
ORDER BY data_inserido;

-- Alterando dados para simulação
UPDATE repertorio
SET data_inserido = '2026-10-18 09:58:37'
WHERE fk_musica = 10
AND fk_usuario = 1;

-- Gráfico de músicas cadastradas e músicas aprendidas
SELECT DATE_FORMAT(data_inserido, '%Y-%m-%d') AS dia_inserido,
DATE_FORMAT(data_atualizacao, '%Y-%m-%d') AS dia_atualizacao,
progresso
FROM repertorio
WHERE fk_usuario = 1
ORDER BY data_inserido;

-- GRÁFICO DE LINHA: MÚSICAS DOMINADAS POR DIA (select usado no graficosModel.buscarProgresso)
SELECT DATE_FORMAT(data_atualizacao, '%Y-%m-%d') AS dia,
COUNT(id) AS qtd_dominadas
FROM repertorio
WHERE fk_usuario = 1
AND progresso = 3
GROUP BY dia
ORDER BY dia;

-- KPI total de músicas
SELECT
COUNT(fk_musica) AS total_musicas
FROM repertorio
WHERE fk_usuario = 1;

-- ALTERAÇÃO DE DATAS