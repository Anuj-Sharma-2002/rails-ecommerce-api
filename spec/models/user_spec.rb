require 'rails_helper'

RSpec.describe User, type: :model do

  describe 'associations' do
    it { should have_many(:products) }
    it { should have_many(:orders) }

    it 'destroys associated products when user is destroyed' do
      user = create(:user)
      create(:product, user: user)

      expect { user.destroy }.to change(Product, :count).by(-1)
    end

    it 'destroys associated orders when user is destroyed' do
      user = create(:user)
      create(:order, user: user)

      expect { user.destroy }.to change(Order, :count).by(-1)
    end
  end

  describe 'validations' do
    it 'validates uniqueness of email' do
      User.create!(
        email: 'test@example.com',
        password: 'Password@123'
      )

      user = User.new(
        email: 'test@example.com',
        password: 'Password@123'
      )

      expect(user.valid?).to be false
      expect(user.errors[:email]).to include('has already been taken')
    end
  end


  describe 'enums' do
    it do
      should define_enum_for(:role)
        .with_values(buyer: 0, seller: 1, admin: 2)
    end
  end

  describe 'callbacks' do
    it 'sets default role to buyer for new users' do
      user = User.new
      expect(user.role).to eq('buyer')
    end

    it 'does not override role if already set' do
      user = User.new(role: 'admin')
      expect(user.role).to eq('admin')
    end
  end


  describe 'devise modules' do
    it 'includes database_authenticatable module' do
      expect(User.devise_modules).to include(:database_authenticatable)
    end

    it 'includes registerable module' do
      expect(User.devise_modules).to include(:registerable)
    end

    it 'includes jwt_authenticatable module' do
      expect(User.devise_modules).to include(:jwt_authenticatable)
    end
  end
end
