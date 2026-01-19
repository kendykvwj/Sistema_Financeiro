#!/usr/bin/env ruby

# Finance App - Test Script
# Execute: rails runner script/test_finance.rb

puts "\n" + "="*60
puts "FINANCE APP - TESTE FUNCIONAL"
puts "="*60 + "\n"

# Criar usuário
puts "1️⃣  CRIANDO USUÁRIO..."
user = User.create!(email: "usuario#{Time.now.to_i}@finance.com", password: "senha123456", password_confirmation: "senha123456")
puts "✅ Usuário criado: #{user.email}\n"

# Criar categorias
puts "2️⃣  CRIANDO CATEGORIAS..."
salary_category = user.account_categories.create!(name: "Salário", kind: :income)
puts "✅ Categoria criada: #{salary_category.name} (#{salary_category.kind})"

food_category = user.account_categories.create!(name: "Alimentação", kind: :expense)
puts "✅ Categoria criada: #{food_category.name} (#{food_category.kind})\n"

# Criar transações
puts "3️⃣  CRIANDO TRANSAÇÕES..."
transaction1 = user.account_transactions.create!(
  description: "Salário Janeiro",
  amount: 5000.00,
  date: Date.today,
  account_category: salary_category,
  kind: :income
)
puts "✅ Receita: +R$ #{transaction1.amount} - #{transaction1.description}"

transaction2 = user.account_transactions.create!(
  description: "Supermercado",
  amount: 250.50,
  date: Date.today,
  account_category: food_category,
  kind: :expense
)
puts "✅ Despesa: -R$ #{transaction2.amount} - #{transaction2.description}\n"

# Calculos
puts "4️⃣  RESUMO FINANCEIRO"
puts "-" * 60
total_income = user.account_transactions.where(kind: :income).sum(:amount)
total_expense = user.account_transactions.where(kind: :expense).sum(:amount)
balance = total_income - total_expense

puts "💰 Receitas Totais:  R$ #{format('%.2f', total_income)}"
puts "💸 Despesas Totais:  R$ #{format('%.2f', total_expense)}"
puts "📊 Saldo:            R$ #{format('%.2f', balance)}"
puts "-" * 60 + "\n"

# Listar transações
puts "5️⃣  LISTANDO TODAS AS TRANSAÇÕES"
puts "-" * 60
user.account_transactions.each do |trans|
  type_symbol = trans.kind == "income" ? "📈" : "📉"
  symbol = trans.kind == "income" ? "+" : "-"
  puts "#{type_symbol} #{trans.description.ljust(25)} | #{symbol}R$ #{trans.amount} | #{trans.date}"
end
puts "-" * 60 + "\n"

# Verificar categorias
puts "6️⃣  CATEGORIAS DO USUÁRIO"
puts "-" * 60
user.account_categories.each do |category|
  count = category.account_transactions.count
  type_symbol = category.kind == "income" ? "📈" : "📉"
  puts "#{type_symbol} #{category.name.ljust(20)} | #{count} transação(ões)"
end
puts "-" * 60 + "\n"

# Atualizar transação
puts "7️⃣  ATUALIZANDO TRANSAÇÃO..."
transaction2.update!(amount: 300.00)
puts "✅ Despesa atualizada para: -R$ #{transaction2.amount}\n"

# Deletar transação
puts "8️⃣  DELETANDO TRANSAÇÃO..."
transaction_to_delete = user.account_transactions.create!(
  description: "Teste - Será deletado",
  amount: 100.00,
  date: Date.today,
  account_category: food_category,
  kind: :expense
)
puts "⏳ Transação criada: #{transaction_to_delete.description}"
transaction_to_delete.destroy
puts "✅ Transação deletada\n"

# Resumo final
puts "9️⃣  RESUMO FINAL"
puts "="*60
puts "Total de usuários: #{User.count}"
puts "Total de categorias: #{AccountCategory.count}"
puts "Total de transações: #{AccountTransaction.count}"
puts "="*60 + "\n"

puts "✨ TESTE CONCLUÍDO COM SUCESSO! ✨\n"
