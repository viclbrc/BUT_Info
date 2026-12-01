#!/usr/bin/env bash
#
# start.sh — démarre l'environnement du TD3 R3.01
#
# Au premier lancement, crée le fichier .env (paramètres de la base).
# Les images viennent du Docker Hub : soyez connecté (docker login).

set -euo pipefail
cd "$(dirname "$0")"

die() { echo "Erreur : $*" >&2; exit 1; }

# --- Docker est-il là ? ------------------------------------------------------
command -v docker >/dev/null 2>&1 || die "Docker n'est pas installé."
docker info >/dev/null 2>&1 || die "Docker ne répond pas. Lancez Docker Desktop (ou le service Docker) puis réessayez."
docker compose version >/dev/null 2>&1 || die "La commande « docker compose » est introuvable (Docker Compose v2 requis)."

# --- Création du .env au premier lancement ----------------------------------
if [[ ! -f .env ]]; then
    echo "==> Premier lancement : création du fichier .env"
    cat > .env <<EOF
# Généré par start.sh le $(date '+%d/%m/%Y à %H:%M')
# Ne modifiez pas ce fichier : la base a été créée avec ces valeurs.

DB_HOST=mariadb
DB_PORT=3306
DB_DATABASE=r301_td3
DB_USERNAME=r301
DB_PASSWORD=zorgLub!22
EOF
fi

# --- Dossiers du projet -------------------------------------------------------
mkdir -p app/html app/database app/db

# MariaDB doit tourner avec votre identifiant, pour que app/db vous appartienne
if docker info --format '{{.SecurityOptions}}' 2>/dev/null | grep -q rootless; then
    # Docker rootless (IUT) : le root du conteneur, c'est vous
    DB_RUN_USER="0:0"
    DB_DAEMON_USER=root
    R301_STAY_ROOT=1
else
    DB_RUN_USER="$(id -u):$(id -g)"
    DB_DAEMON_USER="$(id -u)"
    R301_STAY_ROOT=
fi
export DB_RUN_USER DB_DAEMON_USER R301_STAY_ROOT

# --- Démarrage ----------------------------------------------------------------
echo "==> Démarrage des conteneurs (le premier lancement peut prendre quelques minutes)"
if ! docker compose up -d --wait; then
    cat >&2 <<EOF

Le démarrage a échoué.
Si le message parle de « pull rate limit » ou de « pull access denied »,
connectez-vous au Docker Hub avec votre compte personnel, puis relancez ./start.sh :

    docker login

Pour voir les messages de la base : docker compose logs mariadb
EOF
    exit 1
fi

# shellcheck disable=SC1091
source .env

cat <<EOF

Environnement prêt.

  Site            http://localhost:8000
  phpMyAdmin      http://localhost:8001
  MariaDB         127.0.0.1:13306  base $DB_DATABASE  utilisateur $DB_USERNAME
                  mot de passe : $DB_PASSWORD

  Votre projet    dossier app/ (ouvrez-le dans VSC)
  Votre base      dossier app/db/ (ne pas modifier à la main)
  Terminal PHP    docker compose exec myapp bash
  Arrêt           ./stop.sh   (à lancer avant de quitter le poste)
EOF
