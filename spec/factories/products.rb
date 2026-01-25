FactoryBot.define do
  factory :product do
    name { "Test Product" }
    price { 100 }
    association :user
    stock {100}
  end
end
