#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.

#!/bin/sh

docker rm -f pg-csv >/dev/null 2>&1 || true

docker run -d \
  --name pg-csv \
  --restart unless-stopped \
  -p 5433:5432 \
  -e POSTGRES_DB=shoplite \
  -e POSTGRES_USER=shoplite \
  -e POSTGRES_PASSWORD=csv2026 \
  -v pgdata-csv:/var/lib/postgresql/data \
  postgres:15-alpine