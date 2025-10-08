# Rotten_potatoes_v1
 Aplicação web desenvolvida em Ruby on Rails como uma implementação prática do exemplo "Rotten Potatoes"

 O objetivo principal é demonstrar os conceitos fundamentais do framework Rails, incluindo a arquitetura MVC, roteamento RESTful e a interação com o banco de dados através do ActiveRecord para realizar operações de CRUD (Create, Read, Update, Delete) em um recurso de filmes.

# Funcionalidades
A aplicação implementa um ciclo de vida completo para o gerenciamento de filmes:

Listar: Visualizar todos os filmes cadastrados em uma tabela na página inicial.

Exibir: Ver os detalhes completos de um filme específico em uma página dedicada.

Adicionar: Criar um novo filme através de um formulário.

Editar: Atualizar as informações de um filme existente.

Excluir: Remover um filme do banco de dados.

# Tecnologias e Conceitos Aplicados
A implementação segue as convenções e padrões do Rails apresentados nos slides da disciplina:


Arquitetura MVC (Model-View-Controller): A estrutura da aplicação separa claramente as responsabilidades:



Model (Movie): Responsável pela lógica de dados e comunicação com o banco de dados, utilizando o ActiveRecord. Herda de 


ActiveRecord::Base para conectar o modelo à tabela do banco de dados. 

View: Templates ERB responsáveis pela camada de apresentação (HTML).

Controller (MoviesController): Recebe as requisições, interage com o Model para buscar ou manipular dados e renderiza a View apropriada para o usuário.


ActiveRecord: Utilizado como a camada de ORM (Object-Relational Mapping), mapeando a classe Movie para a tabela movies no banco de dados e fornecendo métodos para as operações de CRUD. 



Roteamento RESTful: As rotas são definidas de forma declarativa no arquivo config/routes.rb usando resources :movies, que cria automaticamente as sete rotas padrão para o recurso de filmes. 



Database Migrations: As alterações no esquema do banco de dados, como a criação da tabela movies, são gerenciadas através de scripts de migração, permitindo o versionamento e a replicação do banco de dados em diferentes ambientes. 



Convention over Configuration: O projeto aproveita as convenções do Rails para reduzir a necessidade de configuração explícita, como o mapeamento automático de nomes de controllers para views e de modelos para tabelas. 

# Pré-requisitos
Antes de começar, certifique-se de que você tem o seguinte software instalado em sua máquina:

Ruby (versão 3.0 ou superior)

Rails (versão 7.0 ou superior)

Bundler

Git

# Instalação e Execução
Siga os passos abaixo para clonar, configurar e executar a aplicação localmente:

Clone o repositório:

Bash

git clone https://github.com/seu-usuario/proj1_es_rottenpotatoes.git
Navegue até o diretório do projeto:

Bash

cd proj1_es_rottenpotatoes_clone
Instale as dependências (gems):

Bash

bundle install
Crie e prepare o banco de dados:
Este comando irá executar as migrations para criar as tabelas necessárias. 

Bash
rails db:migrate

Bash
Execute o seed
rails db:seed

Inicie o servidor Rails:

Bash

rails server
Acesse a aplicação:
Abra seu navegador e acesse http://localhost:3000. Você verá a página principal com a lista de filmes.

# Estrutura do Projeto
Os arquivos principais que compõem a lógica da aplicação estão localizados em:

app/models/movie.rb: A definição do modelo Movie.

app/controllers/movies_controller.rb: Onde estão as ações de CRUD.

app/views/movies/: A pasta que contém os templates HTML para cada ação (index, show, new, edit).

config/routes.rb: Onde as rotas da aplicação são definidas.

db/migrate/: Contém os arquivos de migração do banco de dados.
