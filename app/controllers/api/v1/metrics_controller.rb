module Api
  module V1
    class MetricsController < BaseController
      def recovery
        abandoned_count = current_tenant.carts.where.not(abandoned_at: nil).count
        recovered_count = current_tenant.carts.where.not(recovered_at: nil).count

        conversion_rate =
          if abandoned_count.zero?
            0.0
          else
            ((recovered_count.to_f / abandoned_count) * 100).round(2)
          end

        render json: {
          abandoned_carts: abandoned_count,
          recovered_carts: recovered_count,
          conversion_rate: conversion_rate
        }
      end
    end
  end
end
