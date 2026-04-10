require "rails_helper"

RSpec.describe Cart, type: :model do
  it "is valid with tenant, external_id, and status" do
    expect(build(:cart)).to be_valid
  end

  it "is invalid without external_id" do
    expect(build(:cart, external_id: nil)).not_to be_valid
  end

  it "is invalid without status" do
    expect(build(:cart, status: nil)).not_to be_valid
  end
end
