#!/usr/bin/env bash
# Rebuild et redémarrage d'Axelor (service "app" uniquement)
set -euo pipefail

# Éviter les demandes interactives "Username/Password" dans les scripts automatisés.
export GIT_TERMINAL_PROMPT=0

# Derniers commits des modules personnalisés : tout changement invalide leur couche de build.
# Dépôts privés : GIT_TOKEN=xxx GITLAB_TOKEN=yyy ./Rebuild.sh
if [ -n "${GIT_TOKEN:-}" ]; then
  CUSTO_URL="https://x-access-token:${GIT_TOKEN}@github.com/softstream2027/n2f-custo.git"
else
  CUSTO_URL="https://github.com/softstream2027/n2f-custo.git"
fi

if [ -n "${GITLAB_TOKEN:-}" ]; then
  CHATBOT_URL="https://oauth2:${GITLAB_TOKEN}@gitlab.com/k8s-axelor/softstream-chatbot.git"
else
  CHATBOT_URL="https://gitlab.com/k8s-axelor/softstream-chatbot.git"
fi

CUSTO_REV="$(git ls-remote "$CUSTO_URL" refs/heads/main | cut -f1)"
[ -n "$CUSTO_REV" ] || { echo "Impossible de lire le dernier commit de n2f-custo"; exit 1; }
CHATBOT_REV="$(git ls-remote "$CHATBOT_URL" refs/heads/n2f-axelor-9 | cut -f1)"
if [ -z "$CHATBOT_REV" ]; then
  if [ -z "${GITLAB_TOKEN:-}" ]; then
    echo "Impossible de lire softstream-chatbot : dépôt GitLab privé ou inaccessible." >&2
    echo "Définissez GITLAB_TOKEN puis relancez : GITLAB_TOKEN=... GIT_TOKEN=... ./Rebuild.sh" >&2
  else
    echo "Impossible de lire le dernier commit de softstream-chatbot avec GITLAB_TOKEN." >&2
  fi
  exit 1
fi

export CUSTO_REV CHATBOT_REV
printf 'n2f-custo @ %s\nsoftstream-chatbot @ %s\n' "$CUSTO_REV" "$CHATBOT_REV"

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
