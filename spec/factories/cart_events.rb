FactoryBot.define do
  factory :cart_event do
    association :tenant
    association :cart, tenant: tenant
    sequence(:event_id) { |n| "evt-#{n}" }
    event_type { "item_added" }
    occurred_at { Time.current }
    payload { { "product_id" => "p-1", "quantity" => 1 } }
  end
end
