-- =========================================================
-- NoiseForge - DADOS DE DEMONSTRAÇÃO PARA A APRESENTAÇÃO
-- Rodar DEPOIS do script-tabelas.sql
--
-- Login de demonstração:
--   email: demo@noiseforge.com
--   senha: demo123
--
-- Resultado esperado na dashboard:
--   KPIs  -> Para aprender: 3 | Aprendendo: 4 | Dominadas: 9
--   Barras -> Guitarra 6 | Baixo 3 | Violão 3 | Piano 2 | Canto 2
--   Linha  -> 1, 2, 4, 5, 6, 7, 8, 9 músicas dominadas (20/10 até 30/11)
-- =========================================================

USE noiseforge;

-- PARA REFAZER DO ZERO (descomente e rode antes dos inserts)
-- DELETE FROM repertorio WHERE fk_usuario = 100;
-- DELETE FROM musica WHERE id BETWEEN 101 AND 116;
-- DELETE FROM usuario WHERE id = 100;

-- Usuário de demonstração (id fixo 100 para não misturar com os usuários reais)
INSERT INTO usuario (id, nome, email, senha) VALUES
(100, 'Demo NoiseForge', 'demo@noiseforge.com', 'demo123');

-- Músicas (id fixo 101 a 116; capa é o logo do projeto)
INSERT INTO musica (id, id_spotify, titulo, artista, album, capa_url) VALUES
(101, 'demo_01', 'When You Sleep', 'My Bloody Valentine', 'Loveless', '../assets/icon/noiseforgeLogo.png'),
(102, 'demo_02', 'Only Shallow', 'My Bloody Valentine', 'Loveless', '../assets/icon/noiseforgeLogo.png'),
(103, 'demo_03', 'Alison', 'Slowdive', 'Souvlaki', '../assets/icon/noiseforgeLogo.png'),
(104, 'demo_04', 'Come as You Are', 'Nirvana', 'Nevermind', '../assets/icon/noiseforgeLogo.png'),
(105, 'demo_05', 'Wonderwall', 'Oasis', '(What''s the Story) Morning Glory?', '../assets/icon/noiseforgeLogo.png'),
(106, 'demo_06', 'Sometimes', 'My Bloody Valentine', 'Loveless', '../assets/icon/noiseforgeLogo.png'),
(107, 'demo_07', 'Clair de Lune', 'Claude Debussy', 'Suite Bergamasque', '../assets/icon/noiseforgeLogo.png'),
(108, 'demo_08', 'Seven Nation Army', 'The White Stripes', 'Elephant', '../assets/icon/noiseforgeLogo.png'),
(109, 'demo_09', 'Vapour Trail', 'Ride', 'Nowhere', '../assets/icon/noiseforgeLogo.png'),
(110, 'demo_10', 'Soon', 'My Bloody Valentine', 'Loveless', '../assets/icon/noiseforgeLogo.png'),
(111, 'demo_11', 'Sugar for the Pill', 'Slowdive', 'Slowdive', '../assets/icon/noiseforgeLogo.png'),
(112, 'demo_12', 'Creep', 'Radiohead', 'Pablo Honey', '../assets/icon/noiseforgeLogo.png'),
(113, 'demo_13', 'Gymnopédie No. 1', 'Erik Satie', 'Gymnopédies', '../assets/icon/noiseforgeLogo.png'),
(114, 'demo_14', 'Blown a Wish', 'My Bloody Valentine', 'Loveless', '../assets/icon/noiseforgeLogo.png'),
(115, 'demo_15', 'Dagger', 'Slowdive', 'Souvlaki', '../assets/icon/noiseforgeLogo.png'),
(116, 'demo_16', 'Teardrop', 'Massive Attack', 'Mezzanine', '../assets/icon/noiseforgeLogo.png');

-- Repertório do usuário demo
-- data_inserido = quando cadastrou | data_atualizacao = quando avançou de nível
INSERT INTO repertorio (fk_usuario, fk_musica, instrumento, progresso, data_inserido, data_atualizacao) VALUES
-- DOMINADAS (progresso 3) -> formam a linha do gráfico
(100, 101, 'Guitarra', 3, '2026-10-12 19:00:00', '2026-10-20 21:30:00'),
(100, 102, 'Guitarra', 3, '2026-10-12 19:05:00', '2026-10-27 20:10:00'),
(100, 103, 'Guitarra', 3, '2026-10-15 18:40:00', '2026-11-03 22:00:00'),
(100, 104, 'Baixo',    3, '2026-10-18 14:20:00', '2026-11-03 22:15:00'),
(100, 105, 'Violão',   3, '2026-10-20 20:00:00', '2026-11-10 19:45:00'),
(100, 106, 'Violão',   3, '2026-10-25 16:30:00', '2026-11-17 21:00:00'),
(100, 107, 'Piano',    3, '2026-10-28 19:10:00', '2026-11-24 20:30:00'),
(100, 108, 'Baixo',    3, '2026-11-01 15:00:00', '2026-11-28 18:20:00'),
(100, 109, 'Guitarra', 3, '2026-11-05 21:00:00', '2026-11-30 22:40:00'),
-- APRENDENDO (progresso 2)
(100, 110, 'Guitarra', 2, '2026-11-10 20:00:00', '2026-11-18 21:10:00'),
(100, 111, 'Baixo',    2, '2026-11-15 17:30:00', '2026-11-22 19:00:00'),
(100, 112, 'Violão',   2, '2026-11-20 19:20:00', '2026-11-26 20:05:00'),
(100, 113, 'Piano',    2, '2026-11-22 18:00:00', '2026-11-29 19:30:00'),
-- PARA APRENDER (progresso 1) -> datas iguais, ainda não avançou
(100, 114, 'Canto',    1, '2026-11-27 20:00:00', '2026-11-27 20:00:00'),
(100, 115, 'Guitarra', 1, '2026-11-29 21:15:00', '2026-11-29 21:15:00'),
(100, 116, 'Canto',    1, '2026-11-30 18:45:00', '2026-11-30 18:45:00');

-- CONFERÊNCIA (mesmos selects usados no graficosModel)
SELECT instrumento, COUNT(fk_musica) AS qtd_musicas
FROM repertorio
WHERE fk_usuario = 100
GROUP BY instrumento;

SELECT DATE_FORMAT(data_atualizacao, '%Y-%m-%d') AS dia,
COUNT(id) AS qtd_dominadas
FROM repertorio
WHERE fk_usuario = 100
AND progresso = 3
GROUP BY dia
ORDER BY dia;
