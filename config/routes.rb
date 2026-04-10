require "sidekiq/web"

Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      post "events/cart", to: "cart_events#create"
      post "recovery-rules", to: "recovery_rules#upsert"
      get "metrics/recovery", to: "metrics#recovery"
    end
  end

  if Rails.env.development?
    mount Sidekiq::Web => "/sidekiq"
  end
end
