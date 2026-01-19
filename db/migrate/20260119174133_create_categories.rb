class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :account_categories do |t|
      t.string :name
      t.integer :kind, default: 0
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
