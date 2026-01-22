class Product < ApplicationRecord
  belongs_to :user

  validates :name, :price, :stock, presence: true
end
