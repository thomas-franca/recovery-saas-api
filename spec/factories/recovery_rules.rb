FactoryBot.define do
  factory :recovery_rule do
    tenant { nil }
    abandoned_after_minutes { 1 }
  end
end
