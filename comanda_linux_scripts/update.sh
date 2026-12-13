#!/bin/bash
git pull
docker compose exec app composer install
docker compose exec app php artisan migrate --force
docker compose exec app php artisan optimize
docker compose restart
