# Recovery SaaS API

Multi-tenant API for cart event ingestion, abandoned cart detection, and recovery metrics.

## Stack

- Ruby 3.3
- Rails API
- PostgreSQL
- Redis
- Sidekiq + sidekiq-cron
- RSpec + FactoryBot
- Docker Compose

## Implemented MVP Features

- Tenant authentication via `X-API-Key` header
- Cart event ingestion (`POST /api/v1/events/cart`)
- Tenant abandonment rule upsert (`POST /api/v1/recovery-rules`)
- Recovery metrics (`GET /api/v1/metrics/recovery`)
- Periodic abandoned-cart job (`MarkAbandonedCartsJob`)

## Endpoints

### `POST /api/v1/events/cart`

Creates a cart event and updates cart status:
- `purchased` -> `recovered`
- other event types -> `active`

Example:

```bash
curl -X POST http://localhost:3000/api/v1/events/cart \
  -H "Content-Type: application/json" \
  -H "X-API-Key: demo-key-123" \
  -d '{
    "event_id":"evt_1",
    "cart_id":"cart_42",
    "event_type":"item_added",
    "occurred_at":"2026-04-10T02:10:00Z",
    "payload":{"product_id":"p1","quantity":2}
  }'
```

### `POST /api/v1/recovery-rules`

Creates or updates the tenant abandonment rule.

```bash
curl -X POST http://localhost:3000/api/v1/recovery-rules \
  -H "Content-Type: application/json" \
  -H "X-API-Key: demo-key-123" \
  -d '{"abandoned_after_minutes":180}'
```

### `GET /api/v1/metrics/recovery`

Returns:
- `abandoned_carts`
- `recovered_carts`
- `conversion_rate`

```bash
curl http://localhost:3000/api/v1/metrics/recovery \
  -H "X-API-Key: demo-key-123"
```

### `GET /up`

Application healthcheck endpoint.

## Run Locally with Docker

```bash
sudo docker compose up --build api worker db redis
```

Development-only note:
- `docker-compose.yml` uses local credentials (for example `POSTGRES_PASSWORD=postgres`) for local setup only.
- Do not reuse these credentials in production.

Healthcheck:

```bash
curl http://localhost:3000/up
```

## Run Tests

```bash
sudo docker compose run --rm test
```

## Scheduler

The `worker` loads cron jobs at startup:
- `mark_abandoned_carts_job`: runs every 5 minutes.

You can confirm this in Sidekiq logs:
- `Cron Jobs - added job with name mark_abandoned_carts_job`
