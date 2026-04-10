module Api
  module V1
    class BaseController < ApplicationController
      before_action :authenticate_tenant!

      private

      attr_reader :current_tenant

      def authenticate_tenant!
        api_key = request.headers["X-API-Key"]
        @current_tenant = Tenant.find_by(api_key: api_key)
        return if @current_tenant.present?

        render json: { error: "Unauthorized" }, status: :unauthorized
      end
    end
  end
end
