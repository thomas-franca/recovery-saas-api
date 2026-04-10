FactoryBot.define do
  factory :cart do
    tenant { nil }
    external_id { "MyString" }
    status { "MyString" }
    abandoned_at { "2026-04-10 01:44:55" }
    recovered_at { "2026-04-10 01:44:55" }
  end
end
