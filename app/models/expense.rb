# app/models/expense.rb
class Expense < ApplicationRecord
  belongs_to :trip
  belongs_to :user
end
