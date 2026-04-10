module Api
  module V1
    class CartEventsController < BaseController
      def create
        cart = current_tenant.carts.find_or_create_by!(external_id: event_params[:cart_id]) do |c|
          c.status = "active"
        end

        occurred_at = Time.zone.parse(event_params[:occurred_at].to_s)

        event = current_tenant.cart_events.create!(
          cart: cart,
          event_id: event_params[:event_id],
          event_type: event_params[:event_type],
          occurred_at: occurred_at,
          payload: event_params[:payload] || {}
        )

        apply_cart_status!(cart, event.event_type, occurred_at)

        render json: { id: event.id, status: "accepted" }, status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { error: e.record.errors.full_messages }, status: :unprocessable_entity
      rescue ArgumentError
        render json: { error: [ "occurred_at is invalid" ] }, status: :unprocessable_entity
      end

      private

      def event_params
        params.permit(:event_id, :cart_id, :event_type, :occurred_at, payload: {})
      end

      def apply_cart_status!(cart, event_type, occurred_at)
        if event_type == "purchased"
          cart.update!(status: "recovered", recovered_at: occurred_at, abandoned_at: nil)
          return
        end

        cart.update!(status: "active", abandoned_at: nil)
      end
    end
  end
end
