/* Esse comando serve para apagar todos os registros existentes no banco. */
truncate produtos;

/*Esse comando serve para eliminar a tabela caso ela possua o nome inserido*/
drop table if exists produtos;

/*Esse comando serve para criar uma tabela*/
create table produtos(
	id_produto serial primary key,
	nome varchar(100) not null,
	descricao text,
	codigo_barras varchar(30) unique not null,
	preco numeric(4,2) not null check(preco >=5),
	estoque int default 0 check(estoque >=0),
	ativo bool default true not null,
	criado_em timestamp default now() not null	
);  

/*Esse comando serve para */
insert into produtos(nome, codigo_barras, preco) values
	('Arroz', 1234, 23.00),
	('Feijão', 12345, 25.00),
	('Soja', 123456, 40.25),
	('Farinha de trigo', 1234567, 60.00),
	('massa de macarrão', 12345678, 99.99);

/*Esse comando serve para alterar elementos em uma tabela, ela vem acompanhada de outros comandos*/
alter table produtos

/*Esse comando serve para alterar uma coluna específica*/
alter column preco type numeric(5,2);