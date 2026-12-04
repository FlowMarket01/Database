CREATE DATABASE flowmarket;
USE flowmarket;

CREATE TABLE usuario(
id_usuario INT PRIMARY KEY AUTO_INCREMENT,
nome_completo VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
senha VARCHAR(255) NOT NULL,
telefone CHAR(11) NOT NULL
);

CREATE TABLE porte_mercado(
id_porte INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(45) NOT NULL
);

CREATE TABLE mercado(
id_mercado INT PRIMARY KEY AUTO_INCREMENT,
cnpj CHAR(14) NOT NULL UNIQUE,
razao_social VARCHAR(200) NOT NULL,
nome_fantasia VARCHAR(100),
fk_porte_mercado INT,
fk_usuario INT,
FOREIGN KEY (fk_porte_mercado) REFERENCES porte_mercado(id_porte),
FOREIGN KEY (fk_usuario) REFERENCES usuario(id_usuario)
);

CREATE TABLE caixa(
id_caixa INT AUTO_INCREMENT,
fk_mercado INT,
descricao VARCHAR(75) NOT NULL,
PRIMARY KEY(id_caixa, fk_mercado),
FOREIGN KEY (fk_mercado) REFERENCES mercado(id_mercado)
);

CREATE TABLE alerta(
id_alerta INT PRIMARY KEY AUTO_INCREMENT,
fk_caixa INT,
fk_mercado INT,
data_alerta DATE DEFAULT (CURDATE()),
duracao INT DEFAULT 0,
FOREIGN KEY (fk_caixa) REFERENCES caixa(id_caixa),
FOREIGN KEY (fk_mercado) REFERENCES caixa(fk_mercado)
);

CREATE TABLE regiao_fila(
id_regiao INT PRIMARY KEY AUTO_INCREMENT,
descricao VARCHAR(45) NOT NULL
);

CREATE TABLE status_sensor(
id_status INT PRIMARY KEY AUTO_INCREMENT,
descricao VARCHAR(45)
);

CREATE TABLE sensor(
id_sensor INT PRIMARY KEY AUTO_INCREMENT,
identificacao VARCHAR(150),
fk_status_sensor INT,
fk_regiao_fila INT,
fk_caixa INT,
fk_mercado INT,
FOREIGN KEY (fk_status_sensor) REFERENCES status_sensor(id_status),
FOREIGN KEY (fk_regiao_fila) REFERENCES regiao_fila(id_regiao),
FOREIGN KEY (fk_caixa) REFERENCES caixa(id_caixa),
FOREIGN KEY (fk_mercado) REFERENCES caixa(fk_mercado)
);

CREATE TABLE leitura(
id_leitura INT PRIMARY KEY AUTO_INCREMENT,
fk_sensor INT,
valor_leitura INT,
data_leitura DATETIME DEFAULT CURRENT_TIMESTAMP(),
FOREIGN KEY (fk_sensor) REFERENCES sensor(id_sensor)
);


INSERT INTO usuario(nome_completo, email, senha, telefone) VALUES 
("Antônio Cortez","antonio.cortez@gmail.com",SHA2("ANto@20@", 512),"55-07832154"),
("Maria das Graças","maria.graca1967@gmail.com", SHA2("MAgr!55!", 512),"55-18467308"),
("Gabriel Gomes","Gab_gomes@gmail.com",SHA2("GAgo#33#", 512),"11-75090725"),
("Gustavo Almeida de Oliveira","Gustavo7_oliv@outlook.com",SHA2("GustA11!!", 512),"11-27864321"),
("Ricardo da Silva Brito","Ricardo_silva@gmail.com",SHA2("RicSil@12@", 512),"19-13452750"),
("Giovanni vannuchi","Giovanni_vannuchi@gmail.com",SHA2("GioV@99@", 512),"55-07832153"); 

INSERT INTO porte_mercado(nome) VALUES 
("Grande"),
("Médio"),
("Pequeno");

INSERT INTO mercado (cnpj, nome_fantasia, razao_social, fk_usuario, fk_porte_mercado) VALUES 
("53303316000119", "Supermercado Sol e Mar", "Comércio de Alimentos Sol e Mar e Distribuidora de Produtos Hortifrutigranjeiros da Costa Litorânea Ltda.", 1, 1),
("30339128000145", "Hipermercado Preço Justo", "Preço Justo Hipermercados e Logística de Alimentos Perecíveis e Produtos de Limpeza Doméstica S.A.", 2, 2),
("77105916000130", "Minimercado do Bairro", "Minimercado e Mercearia do Bairro Conveniências, Panificação e Comércio de Bebidas em Geral Ltda.", 3, 3),
("85771856000113", "Rede Hortifruti Raízes", "Raízes Hortifruti e Comércio de Produtos Orgânicos, Naturais, Integrais e Suplementos Alimentares Eireli.", 4, 1),
("19451439000169", "Supermercado Vale Verde", "Vale Verde Supermercados, Açougue, Panificação e Comércio Atacadista de Alimentos do Vale Ltda.", 5, 2),
("66859327000121", "Atacadão Pague Menos", "Pague Menos Comércio Atacadista e Varejista de Gêneros Alimentares e Utilidades Domésticas S.A.", 6, 3);


INSERT INTO caixa (fk_mercado, descricao) VALUES
(1, 'Caixa 1'),
(1, 'Caixa 2'),
(1, 'Caixa 3'),
(1, 'Caixa 4'),
(1, 'Caixa 5'),

(2, 'caixa-1 frente de loja'),
(2, 'caixa-2 frente de loja'),
(2, 'caixa-3 self-checkout'),
(2, 'caixa-4 self-checkout'),
(2, 'caixa-5 eletrodomesticos'),

(3, 'caixa-1 mercearia'),
(3, 'caixa-2 padaria'),
(3, 'caixa-3 açougue'),
(3, 'caixa-4 atendimento idoso'),
(3, 'caixa-5 entregas delivery'),

(4, 'caixa-1 hortifruti'),
(4, 'caixa-2 lanchonete e sucos'),
(4, 'caixa-3 produtos organicos'),
(4, 'caixa-4 self-checkout'),
(4, 'caixa-5 trocas e devoluções'),

(5, 'caixa-1 frente de loja'),
(5, 'caixa-2 adega e vinhos'),
(5, 'caixa-3 atendimento gestante'),
(5, 'caixa-4 rotisseria'),
(5, 'caixa-5 e-commerce'),

(6, 'caixa-1 atacado e pallets'),
(6, 'caixa-2 atacado e pallets'),
(6, 'caixa-3 exclusivo cnpj'),
(6, 'caixa-4 atendimento idoso'),
(6, 'caixa-5 separação ifood');

INSERT INTO regiao_fila(descricao) VALUES 
("Região 1"),
("Região 2"),
("Região 3");

INSERT INTO status_sensor(descricao) VALUES
("Ativo"),
("Inativo"),
("Em manutenção");

INSERT INTO sensor (identificacao, fk_status_sensor, fk_regiao_fila, fk_caixa, fk_mercado) VALUES 
("Sensor Caixa 1 - 1", 1, 1, 1, 1),
("Sensor Caixa 1 - 2", 1, 2, 1, 1),
("Sensor Caixa 1 - 3", 1, 3, 1, 1),
("Sensor Caixa 2 - 1", 3, 1, 2, 1),
("Sensor Caixa 2 - 2", 1, 2, 2, 1),
("Sensor Caixa 2 - 3", 1, 3, 2, 1),
("Sensor Caixa 3 - 1", 1, 1, 3, 1),
("Sensor Caixa 3 - 2", 1, 2, 3, 1),
("Sensor Caixa 3 - 3", 1, 3, 3, 1),
("Sensor Caixa 4 - 1", 3, 1, 4, 1),
("Sensor Caixa 4 - 2", 1, 2, 4, 1),
("Sensor Caixa 4 - 3", 1, 3, 4, 1),
("Sensor Caixa 5 - 1", 3, 1, 5, 1),
("Sensor Caixa 5 - 2", 1, 2, 5, 1),
("Sensor Caixa 5 - 3", 1, 3, 5, 1);

INSERT INTO alerta (fk_caixa, fk_mercado, data_alerta, duracao) VALUES
(1, 1, DEFAULT, 5),
(1, 1, '2026-10-25', 10);

UPDATE alerta SET duracao = duracao + 5 WHERE id_alerta = 1;


INSERT INTO leitura (fk_sensor, valor_leitura, data_leitura) VALUES 
(1, 1, '2026-06-01 08:30:00'),
(1, 0, '2026-06-01 08:35:00'),
(2, 1, '2026-06-01 08:40:00'),
(2, 1, '2026-06-01 08:45:00'),
(3, 0, '2026-06-01 08:50:00'),
(3, 1, '2026-06-01 08:55:00'),
(4, 0, '2026-06-01 09:00:00'),
(4, 1, '2026-06-01 09:05:00'),
(5, 1, '2026-06-01 09:10:00'),
(5, 0, '2026-06-01 09:15:00'),
(6, 0, '2026-06-01 09:20:00'),
(6, 1, '2026-06-01 09:25:00');


-- kpi: quantidade de caixas cheios - dashboard 24 horas


CREATE OR REPLACE VIEW vw_kpi_caixa_cheio AS
WITH caixas_cheias AS (
    SELECT
        c.id_caixa,
        c.fk_mercado,
        1 AS indicador_cheia
    FROM caixa AS c
    JOIN sensor AS s
        ON s.fk_caixa = c.id_caixa
        AND s.fk_mercado = c.fk_mercado
    JOIN LATERAL (
        SELECT
            l.data_leitura,
            l.valor_leitura
        FROM leitura AS l
        WHERE l.fk_sensor = s.id_sensor
        ORDER BY
            l.data_leitura DESC,
            l.id_leitura DESC
        LIMIT 1
    ) AS ultima ON TRUE
    WHERE ultima.valor_leitura = 1
      AND ultima.data_leitura >= NOW() - INTERVAL 24 HOUR
    GROUP BY
        c.id_caixa,
        c.fk_mercado
    HAVING COUNT(DISTINCT s.fk_regiao_fila) = 3
),
caixas_status AS (
    SELECT
        u.id_usuario,
        u.email,
        c.id_caixa,
        c.fk_mercado,
        c.descricao,
        CASE
            WHEN cc.indicador_cheia IS NULL THEN 0
            ELSE 1
        END AS caixa_cheia
    FROM usuario AS u
    JOIN mercado AS m
        ON m.fk_usuario = u.id_usuario
    JOIN caixa AS c
        ON c.fk_mercado = m.id_mercado
    LEFT JOIN caixas_cheias AS cc
        ON cc.id_caixa = c.id_caixa
        AND cc.fk_mercado = c.fk_mercado
)
SELECT
    id_usuario,
    email,
    id_caixa,
    fk_mercado,
    descricao,
    caixa_cheia,
    COUNT(*) OVER (PARTITION BY id_usuario) AS total_caixas,
    SUM(caixa_cheia) OVER (PARTITION BY id_usuario) AS qtd_caixas_cheias
FROM caixas_status;


-- kpi: impacto financeiro estimado - dashboard 24 horas
CREATE OR REPLACE VIEW vw_kpi_impacto_estimado AS
SELECT
    m.id_mercado,
    u.email,
    pm.nome AS porte_mercado,
    COALESCE(a.qtd_ocorrencias, 0) AS qtd_ocorrencias,
    CASE
        WHEN pm.nome = 'Grande' THEN 80.30
        WHEN pm.nome = 'Médio' THEN 69.10
        WHEN pm.nome = 'Pequeno' THEN 57.90
        ELSE 0
    END AS ticket_medio,
    ROUND(
        CASE
            WHEN pm.nome = 'Grande' THEN 80.30 * 0.10
            WHEN pm.nome = 'Médio' THEN 69.10 * 0.10
            WHEN pm.nome = 'Pequeno' THEN 57.90 * 0.10
            ELSE 0
        END, 2
    ) AS perda_por_ocorrencia,
    ROUND(
        COALESCE(a.qtd_ocorrencias, 0) *
        CASE
            WHEN pm.nome = 'Grande' THEN 80.30 * 0.10
            WHEN pm.nome = 'Médio' THEN 69.10 * 0.10
            WHEN pm.nome = 'Pequeno' THEN 57.90 * 0.10
            ELSE 0
        END, 2
    ) AS impacto_financeiro_estimado
FROM mercado AS m
JOIN usuario AS u
    ON m.fk_usuario = u.id_usuario
JOIN porte_mercado AS pm
    ON m.fk_porte_mercado = pm.id_porte
LEFT JOIN (
    SELECT
        fk_mercado,
        COUNT(*) AS qtd_ocorrencias
    FROM (
        SELECT
            fk_mercado,
            fk_caixa,
            FLOOR(UNIX_TIMESTAMP(data_alerta) / 300)
                AS intervalo_5min
        FROM alerta
        WHERE data_alerta >= NOW() - INTERVAL 24 HOUR
        GROUP BY fk_mercado, fk_caixa, FLOOR(UNIX_TIMESTAMP(data_alerta) / 300)
    ) AS alertas_5min
    GROUP BY fk_mercado
) AS a
    ON a.fk_mercado = m.id_mercado;

    
CREATE VIEW listarMinutosCheio24h AS

SELECT
            caixa.id_caixa AS idCaixa,
            caixa.descricao AS identificacao,
            mercado.nome_fantasia AS mercado,
            IFNULL(SUM(alerta.duracao), 0) AS minutosFilaCheia
        FROM mercado
            JOIN caixa
                ON caixa.fk_mercado = mercado.id_mercado
            LEFT JOIN alerta
                ON alerta.fk_caixa = caixa.id_caixa
                AND alerta.fk_mercado = caixa.fk_mercado
                AND DATEDIFF(CURDATE(), alerta.data_alerta) BETWEEN 0 AND 1
        GROUP BY caixa.id_caixa, caixa.descricao, mercado.nome_fantasia
        ORDER BY minutosFilaCheia DESC, caixa.id_caixa;
;

select * from listarMinutosCheio24h;

CREATE VIEW vw_kpi_minutos_cheio AS
SELECT
    usuario.email AS email,
    IFNULL(SUM(CASE
        WHEN TIMESTAMPDIFF(DAY, alerta.data_alerta, DATE(NOW())) BETWEEN 0 AND 29 THEN alerta.duracao
    END), 0) AS minutosAtual,
    IFNULL(SUM(CASE
        WHEN TIMESTAMPDIFF(DAY, alerta.data_alerta, DATE(NOW())) BETWEEN 30 AND 59 THEN alerta.duracao
    END), 0) AS minutosAnterior
FROM usuario
    LEFT JOIN mercado
        ON mercado.fk_usuario = usuario.id_usuario
    LEFT JOIN alerta
        ON alerta.fk_mercado = mercado.id_mercado
GROUP BY usuario.email;

select * from vw_kpi_minutos_cheio;


CREATE OR REPLACE VIEW vw_kpi_minutos_por_caixa AS
SELECT
    usuario.email AS email,
    caixa.id_caixa AS idCaixa,
    caixa.descricao AS caixa,
    SUM(alerta.duracao) AS minutos,
    COUNT(DISTINCT alerta.data_alerta) AS diasComRegistro
FROM usuario
    JOIN mercado
        ON mercado.fk_usuario = usuario.id_usuario
    JOIN alerta
        ON alerta.fk_mercado = mercado.id_mercado
    JOIN caixa
        ON caixa.id_caixa = alerta.fk_caixa
        AND caixa.fk_mercado = alerta.fk_mercado
WHERE TIMESTAMPDIFF(DAY, alerta.data_alerta, DATE(NOW())) BETWEEN 0 AND 29
GROUP BY usuario.email, caixa.id_caixa, caixa.descricao;

select * from vw_kpi_minutos_por_caixa;

/*view do gráfico de linha - dash caixa*/

CREATE OR REPLACE VIEW vw_kpi_minutos_cheio AS
SELECT
    usuario.email AS email,
    IFNULL(SUM(CASE
        WHEN TIMESTAMPDIFF(DAY, alerta.data_alerta, DATE(NOW())) BETWEEN 0 AND 29 THEN alerta.duracao
    END), 0) AS minutosAtual,
    IFNULL(SUM(CASE
        WHEN TIMESTAMPDIFF(DAY, alerta.data_alerta, DATE(NOW())) BETWEEN 30 AND 59 THEN alerta.duracao
    END), 0) AS minutosAnterior
FROM usuario
    LEFT JOIN mercado
        ON mercado.fk_usuario = usuario.id_usuario
    LEFT JOIN alerta
        ON alerta.fk_mercado = mercado.id_mercado
GROUP BY usuario.email;

select * from vw_kpi_minutos_cheio;



CREATE VIEW vw_pico_ocupacao_caixa AS
SELECT
	m.fk_usuario AS fk_usuario,
    c.id_caixa AS id_caixa,
    c.fk_mercado AS fk_mercado,
	c.descricao AS identificacao,
	l.data_leitura AS inicio,
	CASE
		WHEN SUM(l.valor_leitura) = 3 THEN "Cheio"
		WHEN SUM(l.valor_leitura) = 2 THEN "Moderado" 
		WHEN SUM(l.valor_leitura) = 1 THEN "Leve"
		ELSE "Vazio"
	END AS nivel
FROM leitura l
JOIN sensor s
	ON s.id_sensor = l.fk_sensor
JOIN caixa c
	ON s.fk_caixa = c.id_caixa
JOIN mercado m
	ON m.id_mercado = c.fk_mercado
GROUP BY c.id_caixa, c.fk_mercado, l.data_leitura
ORDER BY l.data_leitura ASC;

-- SELECT dos alertas
CREATE OR REPLACE VIEW alertas AS
SELECT caixa.descricao, DATE(data_alerta) AS 'data', SUM(duracao) AS 'duracao', caixa.fk_mercado AS 'mercado'
FROM caixa 
JOIN alerta ON fk_caixa = caixa.id_caixa 
GROUP BY caixa.fk_mercado, caixa.descricao, DATE(data_alerta)
ORDER BY DATE(data_alerta) DESC, caixa.descricao, SUM(duracao)
LIMIT 30;

select * from caixa where fk_mercado =1;
