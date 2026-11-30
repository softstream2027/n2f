#!/usr/bin/env bash
# Rebuild et redémarrage d'Axelor (service "app" uniquement)
set -euo pipefail

# Dernier commit du module custom : change => recompilation ; sinon tout reste en cache.
# Dépôt privé : GIT_TOKEN=xxx ./Rebuild.sh
if [ -n "${GIT_TOKEN:-}" ]; then
  URL="https://x-access-token:${GIT_TOKEN}@github.com/softstream2027/n2f-custo.git"
else
  URL="https://github.com/softstream2027/n2f-custo.git"
fi
CUSTO_REV="$(git ls-remote "$URL" main | cut -f1)"
[ -n "$CUSTO_REV" ] || { echo "Impossible de lire le dernier commit de n2f-custo"; exit 1; }
export CUSTO_REV
echo "n2f-custo @ ${CUSTO_REV}"

# 1. Construire d'abord : l'application reste en marche pendant le build,
#    et un build qui échoue ne la coupe pas.
DOCKER_BUILDKIT=1 docker compose build app

# 2. Redémarrer : le conteneur n'est recréé que si l'image a changé.
docker compose up -d app

# 3. Supprimer l'ancienne image devenue sans nom.
docker image prune -f

# PAS de "docker builder prune" partiel ici : il peut supprimer des snapshots encore utilisés
# et provoquer "parent snapshot ... does not exist". Pour libérer de la place, quand il le faut :
#   docker builder prune -af      (tout le cache, cohérent ; le build suivant est plus long)

docker compose logs -f app
