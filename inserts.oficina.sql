use oficina;

select * from cliente;
desc cliente;

insert into cliente ( nome, telefone, endereco) 
values('Maria Manoela da Silva', '35987246792', 'Rua pimentel, centro, 450 - Machado MG'),
       ('Roberta Maria ', '35987246766', 'Rua sol, centro, 120 - Alfenas MG'),
       ( 'Juliano Pereira', '35988846792', 'Rua Bernardes - Jardim nova goiana, 60 - Varginha MG'),
       ( 'Roberto Milan', '35987247892', 'Rua tulipa, vila dos ricos, 230 - Machado MG'),
       ( 'Cristiano Alberto', '35987247552', 'Zona rural, sitío das goiabas - Machado MG'); 
       
desc funcionario;
select * from funcionario;
insert into funcionario(Pname, Sname, endereco, cpf)
values ('Vilmar', 'Francisco', 'Rua dos diamantes - centro, 345 - Machado MG', '14256789021'),
       ('Rosangela', 'Fernandes', 'Rua sao lucas - Jardim florencente, 400 - Machado MG','21345678912'),
       ('Gilberto', 'Luiz', 'Rua maresia - vila dos ricos, 170 - Machado MG','98765432112');
       
update funcionario set idCargo = 1 where idFuncionario = 1;
update funcionario set idCargo = 2 where idFuncionario = 2;
update funcionario set idCargo = 3 where idFuncionario = 3;

insert into funcionario(Pname, Sname, endereco, cpf, idCargo)
values('Marcos', 'Moraes', 'Rua natal - vila dos ipês, 109 - Machado MG','98765432882', 1),
      ('Miriam', 'Almeida', 'Rua poesia - Jardim nova machado, 340 - Machado MG','98765432442',2),
      ('Ester', 'Luiza', 'Rua pinheiro - vila dos ricos, 380 - Machado MG','98765432332',3);
       
select * from cargo;
desc cargo;

insert into cargo(nome) values ('Mecânico'),
                               ('Secretaria'),
                               ('Gerente');
                               
select * from automovel;
desc automovel;
insert into automovel(modelo,dataEntrada,dataEntrega,idCliente) 
values ('Hb20', '2026/03/17', '2026/05/20', 1),
		('Onix', '2026/06/13', '2026/09/12', 2),
        ('Palio', '2026/04/16', '2026/07/09', 3),
        ('civic', '2026/08/27', '2026/10/24', 4),
        ('corola', '2026/02/17', '2026/04/07', 5);
        
update automovel set ano = 2004 where idAutomovel = 1;
update automovel set ano = 2024 where idAutomovel = 2;
update automovel set ano = 2009  where idAutomovel = 3;
update automovel set ano = 2017 where idAutomovel = 4;
update automovel set ano = 2018 where idAutomovel = 5;
	
desc servico;

insert into servico(tipoServico, valorServico, idFuncionario, idautomovel)
values ('Troca de óleo', 150.00, 7, 2),
       ('Revisão geral', 5000.00, 1 , 3),
       ('Orçamento', 7000.00, 7, 5),
	   ('Problema de manuntenção', 1200.00, 7, 1),
	   ('Diágnostico', 150.00, 1, 4);
       
update servico set valorServico = 0.00 where idServico = 3;
select * from funcionario;
select * from servico;


select * from peca;
desc peca;

insert into peca (nome, quantidade, valor) 
values('Filtro de óleo', 2, 250.00),
	  ('Amortecedor', 10, 500.00),
	  ('Bateria', 20, 700.00),
	  ('Motor de partida', 30, 1200.00),
	  ('Mola', 25, 250.00);

select * from servico_peca;  
        
insert into servico_peca(idServico, idPeca, quantidadeUsada)
values (1, 2, 1),
	   (2, 2, 2),
	   (3, 4, 2),
	   (5, 5, 3),
       (4, 4, 3);
       
insert into servico_peca(idServico, idPeca, quantidadeUsada)
values (1, 3, 1);      
