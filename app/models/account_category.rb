class AccountCategory < ApplicationRecord
  self.table_name = "account_categories"

  belongs_to :user
  has_many :account_transactions, dependent: :destroy

  enum :kind, { income: 0, expense: 1 }

  validates :name, presence: true
end
