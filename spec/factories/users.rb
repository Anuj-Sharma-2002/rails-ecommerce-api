FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    password { 'Password@123' }
    role { 'buyer' }
  end
end
