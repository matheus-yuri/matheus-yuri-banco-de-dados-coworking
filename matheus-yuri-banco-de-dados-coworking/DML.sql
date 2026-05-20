INSERT INTO cliente(nome, cpf, email, telefone, data_cadastro)
VALUES
('Matheus Yuri','11111111111','matheus@gmail.com','14999999999','2026-05-20'),
('Alisson Claro','22222222222','alisson@gmail.com','14988888888','2026-05-20'),
('Rafael Pietro','33333333333','rafael@gmail.com','14977777777','2026-05-20'),
('Pedro Martins','44444444444','pedro@gmail.com','14966666666','2026-05-20'),
('Hugo Fermino','55555555555','hugo@gmail.com','14955555555','2026-05-20');



-- DELETE

DELETE FROM reserva_servico
WHERE id_reserva=5;

DELETE FROM reserva
WHERE id_reserva=5;

DELETE FROM servico
WHERE id_servico=5;

DELETE FROM cliente
WHERE id_cliente=5;




