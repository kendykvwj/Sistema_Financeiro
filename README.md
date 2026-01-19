# Sistema Financeiro

Um sistema simples de controle financeiro pessoal, desenvolvido em **Ruby on Rails**, para gerenciar receitas e despesas, organizar categorias e gerar relatórios básicos.

---

## 📝 Funcionalidades

- Cadastro e autenticação de usuários via **Devise**
- Gerenciamento de **categorias** (renda e despesa)
- Registro de **transações financeiras** vinculadas a categorias
- Relatórios simples de receitas e despesas
- Validações de dados para garantir consistência
- Suporte a banco **SQLite** (desenvolvimento) e **PostgreSQL** (produção opcional)

---

## 💻 Tecnologias

- **Ruby 3.x**
- **Rails 8.x**
- **SQLite** (desenvolvimento)
- **PostgreSQL** (produção)
- **Devise** (autenticação)
- **Bootstrap ou Tailwind CSS** (opcional, interface)

---

## 🚀 Instalação

1. Clone o repositório:

```bash
git clone https://github.com/kendykvwj/Sistema_Financeiro.git
cd Sistema_Financeiro
Instale as gems:

bash
Copiar código
bundle install
Configure o banco de dados (SQLite para desenvolvimento):

bash
Copiar código
rails db:create
rails db:migrate
(Opcional) Popule dados iniciais:

ruby
Copiar código
rails console
# Exemplo:
user = User.create!(email: "teste@teste.com", password: "12345678")
cat = user.account_categories.create!(name: "Salário", kind: :income)
tr = user.account_transactions.create!(description: "Janeiro", amount: 5000, date: Date.today, account_category: cat, kind: :income)
Execute o servidor:

bash
Copiar código
rails server
Acesse em http://localhost:3000

📦 Estrutura do Projeto
graphql
Copiar código
app/
├── models/        # Modelos: User, AccountCategory, AccountTransaction
├── controllers/   # Controladores para lógica de negócios
├── views/         # Views para interface web
db/
├── migrate/       # Migrations para criar tabelas e colunas
config/
├── database.yml   # Configuração do banco
🔑 Autenticação
O sistema utiliza Devise para:

Cadastro de usuário

Login e logout

Recuperação de senha

Validação de e-mail e senha

💡 Exemplos de Uso (Rails Console)
ruby
Copiar código
user = User.first
cat  = user.account_categories.create!(name: "Salário", kind: :income)
tr   = user.account_transactions.create!(description: "Janeiro", amount: 5000, date: Date.today, account_category: cat, kind: :income)

user.account_categories      # => retorna todas as categorias do usuário
user.account_transactions    # => retorna todas as transações do usuário
cat.account_transactions     # => retorna transações daquela categoria
