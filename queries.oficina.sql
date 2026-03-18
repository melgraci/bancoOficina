-- consultas/ queries 
use oficina;

-- Exibir todos os automóveis com a data de entrada maior que 2024-01-01.
select * from automovel; 
select * from automovel where dataEntrada > 2024-01-01;


-- Listar os funcionários que possuem o cargo de mecânico.

select * from funcionario;
select * from cargo;
desc cargo;
desc funcionario;
select * from funcionario where idCargo = 1;

-- funcionarios e seus cargos 
select f.Pname, f.Sname , c.nome as cargo from funcionario f
join cargo c on c.idCargo = f.idCargo;
desc funcionario;

-- Mostrar todas as peças com quantidade maior que 10.

select * from peca;
select * from peca where quantidade > 10;

-- Listar os serviços com valor superior a 500.
select * from servico;
select * from servico where valorServico > 200;

-- Listar o nome do cliente e o modelo do automóvel.

select * from cliente; -- nome --idCliente
desc cliente;
desc automovel; 
select nome as nome_cliente, c.idCliente, a.modelo from cliente c 
join automovel a on c.idCliente = a.idCliente;

-- Mostrar todos os serviços realizados com o nome do funcionário responsável.
desc funcionario; -- idFuncionario 
desc servico;

select concat(Pname, ' ' , Sname) as nome_funcionario, s.tipoServico from funcionario f 
join servico s on f.idFuncionario = s.idFuncionario; 

-- Exibir o nome do cliente, o tipo de serviço e o valor do serviço.

desc cliente; -- idCliente, nome
desc servico;-- tipoServico, valorServivo, idautomovel 
desc automovel; -- idAutomovel, idCliente
select * from servico;


select c.nome, s.tipoServico, s.valorServico from cliente c
join automovel a on c.idCliente = a.idCliente
join servico s on a.idAutomovel = s.idAutomovel;

-- Mostrar o total de serviços realizados por cada funcionário.

desc servico; -- idFuncionario
desc funcionario; -- idFuncionario 

select idFuncionario, count(*) as total_servicos
from servico group by idFuncionario;

-- Listar o valor total gasto em serviços por cliente
desc cliente;
desc servico; 
select c.nome, sum(s.valorServico) as total_gasto from cliente c
join automovel a on c.idCliente = a.idCliente
join servico s on a.idAutomovel = s.idAutomovel
group by c.idCliente, c.nome;


-- Listar o nome do cliente, o modelo do automóvel, o serviço realizado e o nome do funcionário.
desc cliente;
desc servico;
desc funcionario;
desc automovel;

select c.nome as nome_cliente, a.modelo, s.tipoServico, f.Pname from cliente c
join automovel a on c.idCliente = a.idCliente
join servico s on a.idAutomovel = s.idAutomovel
join funcionario f on f.idFuncionario = s.idFuncionario;


-- pecas usadas mais de 5 vezes
desc servico_peca;
desc peca;
select p.nome, sum(sp.quantidadeUsada) as total_usado from peca p
join servico_peca sp on p.idPeca = sp.idPeca
group by p.idPeca, p.nome
having sum(sp.quantidadeUsada) > 2;