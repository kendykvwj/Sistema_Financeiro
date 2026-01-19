class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :account_transactions do |t|
      t.string :description
      t.decimal :amount, precision: 10, scale: 2
      t.date :date
      t.integer :kind, default: 0
      t.references :user, null: false, foreign_key: true
      t.references :account_category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
