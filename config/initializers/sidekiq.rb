require "sidekiq"
require "sidekiq/cron/job"

redis_url = ENV.fetch("REDIS_URL", "redis://localhost:6379/1")

Sidekiq.configure_server do |config|
  config.redis = { url: redis_url }

  config.on(:startup) do
    Sidekiq::Cron::Job.load_from_hash(
      "mark_abandoned_carts_job" => {
        "class" => "MarkAbandonedCartsJob",
        "cron" => "*/5 * * * *",
        "queue" => "default",
        "description" => "Marks carts as abandoned based on tenant rule"
      }
    )
  end
end

Sidekiq.configure_client do |config|
  config.redis = { url: redis_url }
end
