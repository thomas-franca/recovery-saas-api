FactoryBot.define do
  factory :cart_event do
    tenant { nil }
    cart { nil }
    event_id { "MyString" }
    event_type { "MyString" }
    occurred_at { "2026-04-10 01:45:52" }
    payload { "" }
  end
end
