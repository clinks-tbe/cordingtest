FactoryBot.define do
  factory :line_item do
    order
    price { 10.0 }
    quantity { 1 }
  end
end
