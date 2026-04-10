require "rails_helper"

RSpec.describe Tenant, type: :model do
  it "is valid with name and api_key" do
    expect(build(:tenant)).to be_valid
  end

  it "is invalid without api_key" do
    expect(build(:tenant, api_key: nil)).not_to be_valid
  end

  it "enforces unique api_key" do
    create(:tenant, api_key: "duplicate-key")
    duplicate = build(:tenant, api_key: "duplicate-key")

    expect(duplicate).not_to be_valid
  end
end
