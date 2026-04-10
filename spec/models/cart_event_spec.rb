require "rails_helper"

RSpec.describe CartEvent, type: :model do
  it "is valid with tenant, cart, event_id, event_type and occurred_at" do
    expect(build(:cart_event)).to be_valid
  end

  it "is invalid without event_id" do
    expect(build(:cart_event, event_id: nil)).not_to be_valid
  end

  it "enforces unique event_id" do
    create(:cart_event, event_id: "evt-unique")
    duplicate = build(:cart_event, event_id: "evt-unique")

    expect(duplicate).not_to be_valid
  end
end
