FactoryBot.define do
  factory :tenant do
    sequence(:name) { |n| "Demo Store #{n}" }
    sequence(:api_key) { |n| "demo-key-#{n}" }
  end
end
