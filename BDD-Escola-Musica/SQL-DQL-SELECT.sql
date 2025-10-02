-- 1) Liste todos os músicos e as orquestras às quais pertencem
SELECT m.Nome AS Musico, o.Nome AS Orquestra, o.Cidade, o.Pais
FROM MUSICOS m
JOIN ORQUESTRAS o ON m.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA;

-- 2) Liste todos os músicos, seus instrumentos e o nível de aptidão
SELECT m.Nome AS Musico, i.Nome AS Instrumento, a.Nivel_Aptidao
FROM APTIDAO_MUSICO_INSTRUMENTO a
JOIN MUSICOS m ON a.MUSICOS_idMUSICO = m.idMUSICO
JOIN INSTRUMENTOS i ON a.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO;

-- 3) Liste os músicos que participaram de apresentações, mostrando a sinfonia e a orquestra
SELECT m.Nome AS Musico, s.Nome AS Sinfonia, o.Nome AS Orquestra
FROM PARTICIPACAO_APRESENTACAO p
JOIN MUSICOS m ON p.MUSICOS_idMUSICO = m.idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA;

-- 4) Quais sinfonias cada orquestra já apresentou
SELECT o.Nome AS Orquestra, s.Nome AS Sinfonia
FROM APRESENTACOES ap
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA;

-- 5) Liste todos os músicos e suas funções em sinfonias
SELECT m.Nome AS Musico, s.Nome AS Sinfonia, f.Funcao
FROM FUNCOES_MUSICO_SINFONIA f
JOIN MUSICOS m ON f.MUSICOS_idMUSICO = m.idMUSICO
JOIN SINFONIAS s ON f.SINFONIAS_idSINFONIA = s.idSINFONIA;

-- 6) Quais músicos já foram maestros em alguma sinfonia
SELECT DISTINCT m.Nome AS Maestro
FROM FUNCOES_MUSICO_SINFONIA f
JOIN MUSICOS m ON f.MUSICOS_idMUSICO = m.idMUSICO
WHERE f.Funcao = 'Maestro';

-- 7) Quais músicos da orquestra de São Paulo participaram de apresentações
SELECT DISTINCT m.Nome AS Musico
FROM MUSICOS m
JOIN ORQUESTRAS o ON m.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
JOIN PARTICIPACAO_APRESENTACAO p ON m.idMUSICO = p.MUSICOS_idMUSICO
WHERE o.Cidade = 'São Paulo';

-- 8) Liste todas as orquestras e o número de músicos que pertencem a cada uma
SELECT o.Nome AS Orquestra, COUNT(m.idMUSICO) AS Qtde_Musicos
FROM ORQUESTRAS o
JOIN MUSICOS m ON o.idORQUESTRA = m.ORQUESTRAS_idORQUESTRA
GROUP BY o.Nome;

-- 9) Quais músicos dominam mais de um instrumento
SELECT m.Nome, COUNT(a.INSTRUMENTOS_idINSTRUMENTO) AS Qtde_Instrumentos
FROM MUSICOS m
JOIN APTIDAO_MUSICO_INSTRUMENTO a ON m.idMUSICO = a.MUSICOS_idMUSICO
GROUP BY m.Nome
HAVING COUNT(a.INSTRUMENTOS_idINSTRUMENTO) > 1;

-- 10) Quais músicos participaram de apresentações em mais de uma orquestra
SELECT m.Nome, COUNT(DISTINCT o.idORQUESTRA) AS Qtde_Orquestras
FROM PARTICIPACAO_APRESENTACAO p
JOIN MUSICOS m ON p.MUSICOS_idMUSICO = m.idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
GROUP BY m.Nome
HAVING COUNT(DISTINCT o.idORQUESTRA) > 1;

-- 11) Liste todas as apresentações, mostrando a sinfonia, orquestra e músicos participantes
SELECT ap.Data_Apresentacao, s.Nome AS Sinfonia, o.Nome AS Orquestra, m.Nome AS Musico
FROM PARTICIPACAO_APRESENTACAO p
JOIN MUSICOS m ON p.MUSICOS_idMUSICO = m.idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA;

-- 12) Quais sinfonias de Beethoven já foram apresentadas por orquestras brasileiras
SELECT DISTINCT s.Nome
FROM APRESENTACOES ap
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
WHERE s.Compositor LIKE 'Beethoven' AND o.Pais = 'Brasil';

-- 13) Liste as orquestras que já apresentaram mais de uma sinfonia
SELECT o.Nome, COUNT(DISTINCT s.idSINFONIA) AS Qtde_Sinfonias
FROM APRESENTACOES ap
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
GROUP BY o.Nome
HAVING COUNT(DISTINCT s.idSINFONIA) > 1;

-- 14) Quais músicos tocam violino e participaram de apresentações da Orquestra de Munique
SELECT DISTINCT m.Nome
FROM MUSICOS m
JOIN APTIDAO_MUSICO_INSTRUMENTO a ON m.idMUSICO = a.MUSICOS_idMUSICO
JOIN INSTRUMENTOS i ON a.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO
JOIN PARTICIPACAO_APRESENTACAO p ON m.idMUSICO = p.MUSICOS_idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
WHERE i.Nome = 'Violino' AND o.Cidade = 'Munique';

-- 15) Quais músicos brasileiros já participaram de apresentações na Alemanha
SELECT DISTINCT m.Nome
FROM MUSICOS m
JOIN PARTICIPACAO_APRESENTACAO p ON m.idMUSICO = p.MUSICOS_idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
WHERE m.Nacionalidade = 'Brasil' AND o.Pais = 'Alemanha';

-- 16) Quais músicos iniciaram aptidão em instrumentos depois do ano 2000
SELECT DISTINCT m.Nome, i.Nome AS Instrumento, a.Data_Inicio_Aptidao
FROM APTIDAO_MUSICO_INSTRUMENTO a
JOIN MUSICOS m ON a.MUSICOS_idMUSICO = m.idMUSICO
JOIN INSTRUMENTOS i ON a.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO
WHERE a.Data_Inicio_Aptidao > '2000-01-01';

-- 17) Liste os músicos e suas funções em cada apresentação de sinfonia
SELECT DISTINCT m.Nome AS Musico, s.Nome AS Sinfonia, f.Funcao
FROM FUNCOES_MUSICO_SINFONIA f
JOIN MUSICOS m ON f.MUSICOS_idMUSICO = m.idMUSICO
JOIN SINFONIAS s ON f.SINFONIAS_idSINFONIA = s.idSINFONIA;

-- 18) Quais sinfonias já foram apresentadas em fevereiro? Mostre músicos, instrumentos e orquestras
SELECT DISTINCT s.Nome AS Sinfonia, o.Nome AS Orquestra, m.Nome AS Musico, i.Nome AS Instrumento
FROM PARTICIPACAO_APRESENTACAO p
JOIN MUSICOS m ON p.MUSICOS_idMUSICO = m.idMUSICO
JOIN INSTRUMENTOS i ON p.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
WHERE MONTH(ap.Data_Apresentacao) = 2;

-- 19) Quais músicos nasceram após 1970 e já participaram de sinfonias de Mozart
SELECT DISTINCT m.Nome
FROM MUSICOS m
JOIN PARTICIPACAO_APRESENTACAO p ON m.idMUSICO = p.MUSICOS_idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
WHERE m.Data_Nascimento > '1970-01-01' AND s.Compositor LIKE 'Mozart';

-- 20) Liste os músicos que atuaram em apresentações tanto como maestro quanto como instrumentistas
SELECT DISTINCT m.Nome
FROM MUSICOS m
JOIN FUNCOES_MUSICO_SINFONIA f ON m.idMUSICO = f.MUSICOS_idMUSICO
WHERE f.Funcao = 'Maestro'
AND m.idMUSICO IN (
    SELECT f2.MUSICOS_idMUSICO
    FROM FUNCOES_MUSICO_SINFONIA f2
    WHERE f2.Funcao <> 'Maestro'
);

CREATE VIEW vw_musicos_orquestras AS
SELECT m.idMUSICO, m.Nome AS Musico, o.Nome AS Orquestra, o.Cidade, o.Pais
FROM MUSICOS m
JOIN ORQUESTRAS o ON m.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA;

SELECT * FROM vw_musicos_orquestras WHERE Cidade = 'São Paulo';


CREATE VIEW vw_participacoes AS
SELECT m.Nome AS Musico, s.Nome AS Sinfonia, o.Nome AS Orquestra, i.Nome AS Instrumento
FROM PARTICIPACAO_APRESENTACAO p
JOIN MUSICOS m ON p.MUSICOS_idMUSICO = m.idMUSICO
JOIN APRESENTACOES ap ON p.APRESENTACOES_idAPRESENTACAO = ap.idAPRESENTACAO
JOIN SINFONIAS s ON ap.SINFONIAS_idSINFONIA = s.idSINFONIA
JOIN ORQUESTRAS o ON ap.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
JOIN INSTRUMENTOS i ON p.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO;

SELECT * FROM vw_participacoes WHERE Sinfonia = 'Eroica';

CREATE OR REPLACE VIEW vw_musicos_instrumentos AS
SELECT 
    m.idMUSICO,
    m.Nome AS Musico, 
    i.Nome AS Instrumento, 
    a.Nivel_Aptidao
FROM APTIDAO_MUSICO_INSTRUMENTO a
JOIN MUSICOS m ON a.MUSICOS_idMUSICO = m.idMUSICO
JOIN INSTRUMENTOS i ON a.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO;

UPDATE MUSICOS m
JOIN ORQUESTRAS o ON m.ORQUESTRAS_idORQUESTRA = o.idORQUESTRA
SET m.Salario = m.Salario * 1.10
WHERE o.Nome = 'Orquestra de São Paulo';

UPDATE APTIDAO_MUSICO_INSTRUMENTO a
JOIN INSTRUMENTOS i ON a.INSTRUMENTOS_idINSTRUMENTO = i.idINSTRUMENTO
SET a.Nivel_Aptidao = 'Avançado'
WHERE i.Nome = 'Violino';

UPDATE ORQUESTRAS
SET Cidade = 'Nova Cidade'
WHERE Nome = 'Orquestra de Munique';

DELETE FROM MUSICOS
WHERE idMUSICO = 10;

DELETE FROM ORQUESTRAS
WHERE idORQUESTRA = 3;

DELETE FROM SINFONIAS
WHERE idSINFONIA = 5;

DELETE FROM PARTICIPACAO_APRESENTACAO
WHERE APRESENTACOES_idAPRESENTACAO IN (
    SELECT idAPRESENTACAO
    FROM APRESENTACOES
    WHERE Data_Apresentacao < '2020-01-01'
);

DELETE FROM APTIDAO_MUSICO_INSTRUMENTO
WHERE MUSICOS_idMUSICO = 7;
