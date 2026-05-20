CREATE DATABASE coworking;

USE coworking;

CREATE TABLE cliente(
	id_cliente INT AUTO_INCREMENT 
    PRIMARY KEY,
    nome VARCHAR(100),
    cpf VARCHAR(14),
    email VARCHAR(100),
    telefone VARCHAR(20),
    data_cadastro DATE
);


CREATE TABLE plano(
	id_plano INT AUTO_INCREMENT 
	PRIMARY KEY,
	nome VARCHAR(50),
	valor_mensal DECIMAL(10.2),
    limite_horas INT,
    categoria VARCHAR(50)
							
);

CREATE TABLE assinatura (
    id_assinatura INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_plano INT,
    data_inicio DATE,

    FOREIGN KEY (id_cliente)
    REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_plano)
    REFERENCES plano(id_plano)
);

CREATE TABLE sala (
    id_sala INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    capacidade INT,
    localizacao VARCHAR(100),
    tipo VARCHAR(50)
);

CREATE TABLE reserva (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_sala INT,
    data_reserva DATE,
    hora_inicio TIME,
    hora_termino TIME,
    status_reserva VARCHAR(30),
    valor_total DECIMAL(10,2),

    FOREIGN KEY (id_cliente)
    REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_sala)
    REFERENCES sala(id_sala)
);

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    descricao VARCHAR(100),
    valor_unitario DECIMAL(10,2),
    disponibilidade VARCHAR(20)
);

CREATE TABLE reserva_servico (
    id_reserva INT,
    id_servico INT,
    quantidade INT,
    valor_cobrado DECIMAL(10,2),

    PRIMARY KEY(id_reserva,id_servico),

    FOREIGN KEY(id_reserva)
    REFERENCES reserva(id_reserva),

    FOREIGN KEY(id_servico)
    REFERENCES servico(id_servico)
);

-- UPDATE

UPDATE cliente
SET telefone='14912345678'
WHERE id_cliente=1;

UPDATE plano
SET valor_mensal=150.00
WHERE id_plano=1;

UPDATE assinatura
SET data_inicio='2026-06-01'
WHERE id_assinatura=1;

UPDATE sala
SET capacidade=8
WHERE id_sala=1;

UPDATE reserva
SET status_reserva='Concluída'
WHERE id_reserva=1;

UPDATE servico
SET valor_unitario=12.00
WHERE id_servico=1;

UPDATE reserva_servico
SET quantidade=3
WHERE id_reserva=1
AND id_servico=1;


USE coworking;
SELECT * FROM cliente;
SELECT * FROM plano;
SELECT * FROM reserva;
SELECT * FROM servico;



-- ALTER TABLE

ALTER TABLE cliente
ADD endereco VARCHAR(100);

ALTER TABLE sala
ADD equipamento VARCHAR(50);

-- DROP TABLE
DROP TABLE assinatura;

DROP TABLE servico;
DROP TABLE reserva_servico;

 -- recriando tabelas excluidas
CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    descricao VARCHAR(100),
    valor_unitario DECIMAL(10,2),
    disponibilidade VARCHAR(20)
);

CREATE TABLE assinatura (
    id_assinatura INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_plano INT,
    data_inicio DATE,

    FOREIGN KEY (id_cliente)
    REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_plano)
    REFERENCES plano(id_plano)
);