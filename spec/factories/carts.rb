FactoryBot.define do
  factory :cart do
    association :tenant
    sequence(:external_id) { |n| "cart-#{n}" }
    status { "active" }
    abandoned_at { nil }
    recovered_at { nil }
  end
end
