require "rails_helper"

RSpec.describe "Cart events", type: :request do
  let!(:tenant) { create(:tenant, api_key: "demo-key-123") }
  let(:headers) do
    {
      "CONTENT_TYPE" => "application/json",
      "X-API-Key" => tenant.api_key
    }
  end

  describe "POST /api/v1/events/cart" do
    let(:payload) do
      {
        event_id: "evt-1",
        cart_id: "cart-42",
        event_type: "item_added",
        occurred_at: "2026-04-10T02:10:00Z",
        payload: { product_id: "p1", quantity: 2 }
      }
    end

    it "creates a cart event and marks cart as active" do
      expect do
        post "/api/v1/events/cart", params: payload.to_json, headers: headers
      end.to change(CartEvent, :count).by(1).and change(Cart, :count).by(1)

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)).to include("status" => "accepted")
      expect(Cart.last.status).to eq("active")
    end

    it "marks the cart as recovered when event_type is purchased" do
      post "/api/v1/events/cart", params: payload.merge(event_id: "evt-2", event_type: "purchased").to_json, headers: headers

      expect(response).to have_http_status(:created)
      expect(Cart.last.status).to eq("recovered")
      expect(Cart.last.recovered_at).not_to be_nil
    end

    it "returns unauthorized without api key" do
      post "/api/v1/events/cart", params: payload.to_json, headers: { "CONTENT_TYPE" => "application/json" }

      expect(response).to have_http_status(:unauthorized)
    end
  end
end
