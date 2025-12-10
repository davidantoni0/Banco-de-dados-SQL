
/*Alunos
* um identificador único para cada aluno (numérico, chave primária, gerado automaticamente);
* nome completo do aluno (texto, obrigatório);
* série/ano escolar do aluno (texto, obrigatório);
* data de nascimento (data).

Livros
* um identificador único para cada livro (numérico, chave primária, gerado automaticamente);
* título do livro (texto, obrigatório);
* nome do autor (texto);
* ano de publicação (número inteiro);
* categoria/tema do livro (texto).

  Empréstimos
* um identificador do empréstimo (numérico, chave primária, gerado automaticamente);
* coluna que referencia qual aluno fez o empréstimo (chave estrangeira para a tabela Alunos, obrigatório);
* coluna que referencia qual livro foi emprestado (chave estrangeira para a tabela Livros, obrigatório);
* data em que o livro foi emprestado (data, obrigatório);
* data prevista para devolução (data);
* data efetiva da devolução (data, pode ser nula já que o aluno pode não ter devolvido ainda).

Insira pelo menos:
* 5 alunos
* 5 livros
* 10 empréstimos

*/

/*Serve para excluir os dados das tabelas selecionadas*/
TRUNCATE emprestimos, alunos , livros;

/*deleta as views e as tabelas(use CASCADE para caso a tabela dependa de dados de outras tabelas(não recomendado))*/

DROP VIEW IF EXISTS relatorio_emprestimos;
DROP TABLE IF EXISTS emprestimos ;
DROP TABLE IF EXISTS alunos;
DROP TABLE IF EXISTS livros;

CREATE TABLE alunos(
	id_aluno serial PRIMARY KEY ,
	nome_aluno varchar(100) NOT NULL,
	serie_aluno varchar(10) NOT NULL,
	data_nascimento date
);

CREATE TABLE livros(
	id_livro serial PRIMARY KEY ,
	titulo_livro varchar NOT NULL ,
	nome_autor varchar(100),
	ano_publicacao int,
	categoria_tema varchar(40)
);

CREATE TABLE emprestimos(
	id_empestimo serial PRIMARY KEY ,
	id_aluno_emprestimo int REFERENCES alunos(id_aluno) ,
	id_livro_emprestimo int REFERENCES livros(id_livro) ,
	data_emprestimo date NOT NULL ,
	previsao_devolucao date,
	data_devolucao date
	);

INSERT INTO alunos(nome_aluno, serie_aluno) VALUES
	('zé', '1'),
	('da', '1'),
	('man', '2'),
	('ga', '2'),
	('zé da manga', '3');

INSERT  INTO livros(titulo_livro, categoria_tema) VALUES 
	('A volta dos que não foram', 'suspense'),
	('As lindas tranças de um careca', 'romance'),
	('Vovó zona 04', 'comédia'),
	('Vovó do pó (guia de vendas)', 'empreendedorismo'),
	('23','23');

INSERT  INTO emprestimos(id_aluno_emprestimo, id_livro_emprestimo, data_emprestimo) VALUES 
	(1, 1, '07-01-1991'),
	(1, 1, '07-01-1991'),
	(2, 1, '07-01-1991'),
	(3, 2, '08-03-1991'),
	(4, 2, '09-03-1991'),
	(4, 3, '12-03-1991'),
	(5, 4, '14-04-1991'),
	(5, 5, '17-04-1991'),
	(5, 2, '27-05-1991'),
	(5, 5, '27-05-1991');

/*Consultas Simples
Listar todos os alunos cadastrados.
Listar todos os livros.
Listar todos os empréstimos.

Consultas com filtro
Mostrar todos os empréstimos feitos por um aluno específico.
mostrar todos os livros de uma detrminada categoria
Mostrar todos os alunos de uma determinada serie.*/

SELECT nome_aluno FROM alunos;
SELECT titulo_livro FROM livros;
SELECT id_empestimo, data_emprestimo FROM emprestimos;

SELECT * FROM emprestimos WHERE id_aluno_emprestimo = 5;
SELECT * FROM alunos WHERE serie_aluno = '2';
SELECT * FROM livros WHERE categoria_tema = 'empreendedorismo';

/*SELECT com JOIN*/

SELECT a.nome_aluno, l.titulo_livro, e.data_emprestimo FROM emprestimos e 
JOIN alunos a ON e.id_aluno_emprestimo = a.id_aluno 
JOIN livros l ON e.id_livro_emprestimo = l.id_livro ;

SELECT * FROM livros WHERE titulo_livro LIKE '%Vovó%';

/*Seleciona o nome do aluno em ordem crescente com um limite de 3 registros(DESC para decrescente)*/

SELECT nome_aluno FROM alunos ORDER BY nome_aluno ASC LIMIT 3;

/*Gera uma contagem de emprestimos(total_emprestimos) baseando-se no id_aluno_emprestimo, ordenado por id.
 * total_emprestimos é uma coluna gerada para esse SELECT*/

SELECT id_aluno_emprestimo, COUNT(*) AS total_emprestimos
FROM emprestimos
GROUP BY id_aluno_emprestimo ORDER BY id_aluno_emprestimo;



/*cria uma tabela virtual para visualização. O exemplo possui a mesma lógica do SELECT anterior(SELECT com JOIN)*/

CREATE VIEW relatorio_emprestimos AS
SELECT a.nome_aluno, l.titulo_livro, e.data_emprestimo
FROM emprestimos e
JOIN alunos a ON e.id_aluno_emprestimo = a.id_aluno
JOIN livros l ON e.id_livro_emprestimo = l.id_livro;





