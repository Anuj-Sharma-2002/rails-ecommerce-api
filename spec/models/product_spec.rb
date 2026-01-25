require 'rails_helper'

RSpec.describe Product, type: :model do

  describe 'associations' do
    it 'belongs to a user' do
      association = Product.reflect_on_association(:user)

      expect(association.macro).to eq(:belongs_to)
    end
  end

  describe 'validations' do
    context 'when name is missing' do
      it 'is invalid' do
        product = Product.new(name: nil, price: 100, stock: 10)

        expect(product.valid?).to be false
        expect(product.errors[:name]).to include("can't be blank")
      end
    end

    context 'when price is missing' do
      it 'is invalid' do
        product = Product.new(name: 'Laptop', price: nil, stock: 10)

        expect(product.valid?).to be false
        expect(product.errors[:price]).to include("can't be blank")
      end
    end

    context 'when stock is missing' do
      it 'is invalid' do
        product = Product.new(name: 'Laptop', price: 100, stock: nil)

        expect(product.valid?).to be false
        expect(product.errors[:stock]).to include("can't be blank")
      end
    end

    context 'when all required attributes are present' do
      it 'is valid' do
        user = create(:user)
        product = Product.new(
          name: 'Laptop',
          price: 1000,
          stock: 5,
          user: user
        )

        expect(product.valid?).to be true
      end
    end
  end
end
