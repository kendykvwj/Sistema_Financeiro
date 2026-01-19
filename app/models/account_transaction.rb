class AccountTransaction < ApplicationRecord
  self.table_name = "account_transactions"

  belongs_to :user
  belongs_to :account_category

  enum :kind, { income: 0, expense: 1 }

  validates :description, :amount, :date, :account_category, presence: true
end
