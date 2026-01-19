# Finance App - Backend Only

Aplicação de gerenciamento de finanças pessoais construída com Rails 8, desenvolvida apenas com backend (sem interface gráfica).

## 🚀 Configuração

### Requisitos
- Ruby 3.2.2
- Rails 8.1.2
- SQLite3

### Instalação

1. Clone o repositório:
```bash
cd /home/embarca/finance_app
```

2. Instale as dependências:
```bash
bundle install
```

3. Configure o banco de dados:
```bash
rails db:drop db:create db:migrate
```

## 📋 Estrutura de Dados

### Modelos

**User** (Usuário)
- Email (único)
- Senha criptografada
- Relações: `has_many :account_categories` e `has_many :account_transactions`

**AccountCategory** (Categoria de Conta)
- Nome
- Tipo (income/expense)
- Usuário (belongs_to)
- Transações (has_many)

**AccountTransaction** (Transação)
- Descrição
- Valor
- Data
- Tipo (income/expense)
- Usuário (belongs_to)
- Categoria (belongs_to)

## 🧪 Testes

### Executar Teste Funcional Completo

Execute o script de teste que valida todas as operações:

```bash
rails runner script/test_finance.rb
```

Este script testa:
1. ✅ Criação de usuário
2. ✅ Criação de categorias
3. ✅ Criação de transações
4. ✅ Cálculos de saldo
5. ✅ Listagem de transações
6. ✅ Atualização de transação
7. ✅ Exclusão de transação

### Usar o Console Rails

Para testar manualmente, use o console interativo:

```bash
rails console
```

#### Exemplos de Uso

**Criar usuário:**
```ruby
user = User.create!(
  email: "usuario@example.com",
  password: "senha123456",
  password_confirmation: "senha123456"
)
```

**Criar categoria:**
```ruby
category = user.account_categories.create!(name: "Salário", kind: :income)
```

**Criar transação:**
```ruby
transaction = user.account_transactions.create!(
  description: "Salário Janeiro",
  amount: 5000.00,
  date: Date.today,
  account_category: category,
  kind: :income
)
```

**Calcular saldo:**
```ruby
income = user.account_transactions.where(kind: :income).sum(:amount)
expense = user.account_transactions.where(kind: :expense).sum(:amount)
balance = income - expense
```

**Listar todas as transações:**
```ruby
user.account_transactions.all
```

**Atualizar transação:**
```ruby
transaction.update!(amount: 5500.00)
```

**Deletar transação:**
```ruby
transaction.destroy
```

## 📊 Validações

As validações estão implementadas nos modelos:

- **User**: Email validado por Devise
- **AccountCategory**: Nome obrigatório
- **AccountTransaction**: Descrição, valor, data e categoria obrigatórios

## 🔐 Segurança

- Senhas criptografadas com bcrypt
- Autenticação implementada com Devise
- Validações de dados em todos os modelos
- Foreign keys configuradas no banco

## 📝 Migrações

As migrações criadas:
- `20260119174056_devise_create_users` - Criar tabela users
- `20260119174133_create_categories` - Criar tabela account_categories
- `20260119174326_create_transactions` - Criar tabela account_transactions

Execute com:
```bash
rails db:migrate:status
```

## 🛠️ Desenvolvimento

Para iniciar o servidor Rails (se necessário):
```bash
rails server -p 3000
```

## 📞 Suporte

Para mais informações sobre Rails, visite: https://guides.rubyonrails.org/

---

**Última atualização**: 19 de Janeiro de 2026
