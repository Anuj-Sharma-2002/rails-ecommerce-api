require 'rails_helper'

RSpec.describe OrderItem, type: :model do
  describe 'associations' do
    it 'belongs to an order' do
      association = OrderItem.reflect_on_association(:order)

      expect(association.macro).to eq(:belongs_to)
    end

    it 'belongs to a product' do
      association = OrderItem.reflect_on_association(:product)

      expect(association.macro).to eq(:belongs_to)
    end
  end
end
