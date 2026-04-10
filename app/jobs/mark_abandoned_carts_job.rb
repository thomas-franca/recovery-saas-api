class MarkAbandonedCartsJob < ApplicationJob
  queue_as :default

  def perform
    Tenant.includes(:recovery_rule).find_each do |tenant|
      rule = tenant.recovery_rule
      next if rule.blank?

      cutoff = Time.current - rule.abandoned_after_minutes.minutes

      tenant.carts
            .where(status: "active", abandoned_at: nil)
            .where("updated_at <= ?", cutoff)
            .find_each do |cart|
        cart.update!(status: "abandoned", abandoned_at: Time.current)
      end
    end
  end
end
