#!/usr/bin/env bash
# Rebuild et redémarrage d'Axelor (service "app" uniquement)
set -euo pipefail

# Dernier commit du module custom : change => recompilation ; sinon tout reste en cache.
# Dépôt privé : GIT_TOKEN=xxx ./rebuild.sh
if [ -n "${GIT_TOKEN:-}" ]; then
  URL="https://x-access-token:${GIT_TOKEN}@github.com/softstream2027/n2f-custo.git"
else
  URL="https://github.com/softstream2027/n2f-custo.git"
fi
CUSTO_REV="$(git ls-remote "$URL" main | cut -f1)"
[ -n "$CUSTO_REV" ] || { echo "Impossible de lire le dernier commit de n2f-custo"; exit 1; }
export CUSTO_REV
echo "n2f-custo @ ${CUSTO_REV}"

docker compose stop app
docker compose rm -f app
DOCKER_BUILDKIT=1 docker compose build app
docker compose up -d app

# Nettoyage : ancienne image sans nom + cache de build au-delà de 5 Go
docker image prune -f
#docker builder prune -f --keep-storage 5GB
docker builder prune -f --reserved-space 5GB

docker compose logs -f app
