#!/usr/bin/env bash
#
# stop.sh — arrête l'environnement du TD3 R3.01
#
# Exporte d'abord la base dans app/database/dump.sql (copie de secours),
# puis arrête les conteneurs. À lancer avant de quitter le poste.

set -euo pipefail
cd "$(dirname "$0")"

docker info >/dev/null 2>&1 || { echo "Erreur : Docker ne répond pas." >&2; exit 1; }

# --- Copie de secours de la base ----------------------------------------------
if [[ -n "$(docker compose ps -q --status running myapp 2>/dev/null)" ]]; then
    echo "==> Copie de secours de la base dans app/database/dump.sql"
    if ! docker compose exec -T myapp r301-db-save; then
        echo "    Attention : la copie de secours a échoué (la base dans app/db/ n'est pas touchée)." >&2
    fi
fi

# --- Arrêt ----------------------------------------------------------------------
echo "==> Arrêt"
docker compose down

echo
echo "Environnement arrêté. Tout votre travail est dans app/ (projet et base)."
