require "rails_helper"

RSpec.describe "Recovery rules", type: :request do
  let!(:tenant) { create(:tenant, api_key: "demo-key-123") }
  let(:headers) do
    {
      "CONTENT_TYPE" => "application/json",
      "X-API-Key" => tenant.api_key
    }
  end

  describe "POST /api/v1/recovery-rules" do
    it "creates a rule for the tenant" do
      expect do
        post "/api/v1/recovery-rules", params: { abandoned_after_minutes: 180 }.to_json, headers: headers
      end.to change(RecoveryRule, :count).by(1)

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to include("abandoned_after_minutes" => 180)
    end

    it "updates the existing rule instead of creating a new one" do
      create(:recovery_rule, tenant: tenant, abandoned_after_minutes: 180)

      expect do
        post "/api/v1/recovery-rules", params: { abandoned_after_minutes: 240 }.to_json, headers: headers
      end.not_to change(RecoveryRule, :count)

      expect(response).to have_http_status(:ok)
      expect(tenant.reload.recovery_rule.abandoned_after_minutes).to eq(240)
    end

    it "returns unauthorized without api key" do
      post "/api/v1/recovery-rules", params: { abandoned_after_minutes: 180 }.to_json, headers: { "CONTENT_TYPE" => "application/json" }

      expect(response).to have_http_status(:unauthorized)
    end
  end
end
