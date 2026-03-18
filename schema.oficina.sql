create database if not exists oficina;
use oficina;
-- drop database oficina;
-- cliente
create table cliente (
    idCliente int primary key auto_increment,
    nome varchar(50),
    telefone varchar(15),
    endereco varchar(255)
);
alter table cliente modify nome varchar(25);

-- funcionario
create table funcionario (
    idFuncionario int primary key auto_increment,
    Pname varchar(30),
    Sname varchar(30),
    endereco varchar(100),
    cpf char(11)
);

create table cargo (
    idCargo int primary key auto_increment,
    nome varchar(30)
);

alter table funcionario add idCargo int;
alter table cargo add  idCargo int primary key auto_increment;

alter table funcionario 
add foreign key (idCargo) references cargo(idCargo);

-- automovel
create table automovel (
    idAutomovel int primary key auto_increment,
    modelo varchar(50),
    dataEntrada date,
    dataEntrega date,
    idCliente int,
    foreign key (idCliente) references cliente(idCliente)
);
alter table automovel add ano year;
-- servico
create table servico (
    idServico int primary key auto_increment,
    tipoServico varchar(50),
    valorServico decimal(10,2),
    idFuncionario int,
    idautomovel int,
    foreign key (idFuncionario) references funcionario(idFuncionario),
    foreign key (idAutomovel) references automovel(idAutomovel)
);

-- peca
create table peca (
    idPeca int primary key auto_increment,
    nome varchar(50),
    quantidade int,
    valor decimal(10,2)
);

create table servico_peca (
    idServico int,
    idPeca int,
    quantidadeUsada int,
    primary key (idServico, idPeca),
    foreign key (idServico) references servico(idServico),
    foreign key (idPeca) references peca(idPeca)
);