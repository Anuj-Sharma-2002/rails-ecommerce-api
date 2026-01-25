require 'rails_helper'

RSpec.describe Order, type: :model do

  describe 'associations' do
    it 'belongs to a user' do
      association = Order.reflect_on_association(:user)

      expect(association.macro).to eq(:belongs_to)
    end

    it 'has many order_items' do
      association = Order.reflect_on_association(:order_items)

      expect(association.macro).to eq(:has_many)
    end

    it 'destroys order_items when order is destroyed' do
      user = create(:user)
      order = create(:order, user: user)
      create(:order_item, order: order)

      expect { order.destroy }.to change(OrderItem, :count).by(-1)
    end
  end

  describe 'enums' do
    it 'defines status enum correctly' do
      expect(Order.statuses).to eq(
        'pending'   => 0,
        'paid'      => 1,
        'cancelled' => 2
      )
    end
  end
end
