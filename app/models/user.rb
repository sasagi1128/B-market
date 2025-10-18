# app/models/user.rb
class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable,
         :rememberable, :validatable

  enum :role, { supporter: 0, entrepreneur: 1 }, suffix: true
end
