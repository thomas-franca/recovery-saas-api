FactoryBot.define do
  factory :recovery_rule do
    association :tenant
    abandoned_after_minutes { 180 }
  end
end
