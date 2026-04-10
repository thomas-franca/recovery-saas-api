require "rails_helper"

RSpec.describe RecoveryRule, type: :model do
  it "is valid with positive abandoned_after_minutes" do
    expect(build(:recovery_rule, abandoned_after_minutes: 180)).to be_valid
  end

  it "is invalid with zero abandoned_after_minutes" do
    expect(build(:recovery_rule, abandoned_after_minutes: 0)).not_to be_valid
  end

  it "is invalid without abandoned_after_minutes" do
    expect(build(:recovery_rule, abandoned_after_minutes: nil)).not_to be_valid
  end
end
