#!/bin/bash
DATA=$(date +%Y%m%d_%H%M)
mkdir -p backups
docker exec $(docker ps -qf name=postgres) pg_dump -U postgres comanda > backups/comanda_$DATA.sql
