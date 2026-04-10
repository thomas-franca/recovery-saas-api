# MVP - Recovery SaaS API

## Problem
Stores lose revenue due to abandoned carts and lack a simple recovery automation flow.

## Must-have Features
1. Cart event ingestion
2. Abandonment rule by inactivity time
3. Recovery trigger via webhook

## Initial Endpoints
- POST /api/v1/events/cart
- POST /api/v1/recovery-rules
- GET /api/v1/metrics/recovery

## Definition of Done
- Docker stack up (api, db, redis, worker)
- Core tests passing
- README with setup and curl examples