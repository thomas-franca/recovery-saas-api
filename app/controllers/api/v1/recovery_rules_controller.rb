module Api
  module V1
    class RecoveryRulesController < BaseController
      def upsert
        rule = current_tenant.recovery_rule || current_tenant.build_recovery_rule
        rule.assign_attributes(recovery_rule_params)
        rule.save!

        render json: serialize(rule), status: :ok
      rescue ActiveRecord::RecordInvalid => e
        render json: { error: e.record.errors.full_messages }, status: :unprocessable_entity
      end

      private

      def recovery_rule_params
        params.permit(:abandoned_after_minutes)
      end

      def serialize(rule)
        {
          id: rule.id,
          abandoned_after_minutes: rule.abandoned_after_minutes
        }
      end
    end
  end
end
