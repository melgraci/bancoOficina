# bancoOficina

📌 Banco de Dados - Oficina Mecânica

Este projeto consiste na modelagem de um banco de dados que simula o funcionamento de uma oficina mecânica, permitindo o controle de clientes, veículos, funcionários, serviços e peças utilizadas.

🗂️ Estrutura do Banco

O banco de dados é composto pelas seguintes tabelas:

cliente – armazena as informações dos clientes;

automovel – registra os veículos associados aos clientes;

funcionario – contém os dados dos funcionários;

cargo – define os cargos dos funcionários (ex: mecânico, gerente, secretária);

servico – registra os serviços realizados nos veículos;

peca – representa as peças disponíveis em estoque;

servico_peca – tabela associativa que relaciona serviços e peças utilizadas (relação muitos-para-muitos).

🔗 Relacionamentos

Um cliente pode possuir vários automóveis;

Um automóvel pode ter vários serviços;

Um funcionário pode realizar vários serviços;

Um serviço pode utilizar várias peças, e uma peça pode ser usada em vários serviços.




✅ instruções de importação no MySQL

Isso deixa seu README com cara de projeto profissional 🚀
