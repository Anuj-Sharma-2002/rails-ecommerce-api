FactoryBot.define do
  factory :order do
    total_price { 500 }
    association :user
  end
end
