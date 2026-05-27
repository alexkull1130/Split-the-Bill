class User < ApplicationRecord
  has_many :trip_participants 
  has_many :trips, through: :trip_participants 
  has_many :expenses
  
  has_secure_password

  validates :name, presence: true, uniqueness: true, length: { minimum: 3, maximum: 30 }
  validates :password, length: { minimum: 6, maximum: 20 }, allow_nil: true
end

