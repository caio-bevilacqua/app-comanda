#!/bin/bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y git curl wget unzip zip software-properties-common
curl -fsSL https://get.docker.com | sudo bash
sudo systemctl enable docker
sudo systemctl start docker
sudo apt install docker-compose-plugin -y
mkdir -p ~/comanda
cd ~/comanda
git clone https://SEU_REPOSITORIO.git .
cp .env.example .env
docker compose up -d
sleep 20
docker compose exec app composer install
docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate --force
docker compose exec app php artisan db:seed --force
docker compose exec app php artisan storage:link
docker compose exec app php artisan optimize
