#!/bin/bash
ARQUIVO=$1
cat "$ARQUIVO" | docker exec -i $(docker ps -qf name=postgres) psql -U postgres comanda
