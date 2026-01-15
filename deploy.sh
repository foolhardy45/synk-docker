#!/usr/bin/env bash
set -euo pipefail

# =========================
# SYNK - Deploy Script
# =========================

DEPLOY_DIR="$(cd "$(dirname "$0")" && pwd)"

API_REPO_URL="https://github.com/DUT-Info-Montreuil/BUT3_2026_SAES5_SYNK-API.git"
FRONT_REPO_URL="https://github.com/DUT-Info-Montreuil/BUT3_2026_SAES5_SYNK-FRONT.git"

API_DIR="BUT3_2026_SAES5_SYNK-API"
FRONT_DIR="BUT3_2026_SAES5_SYNK-FRONT"

COMPOSE_FILE="$DEPLOY_DIR/docker-compose.yml"
ENV_FILE="$DEPLOY_DIR/.env"

log() { echo "[deploy] $*"; }

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || { echo "Missing command: $1"; exit 1; }
}

clone_or_update() {
  local repo_url="$1"
  local target_dir="$2"
  local name
  name="$(basename "$target_dir")"

  if [[ -d "$target_dir/.git" ]]; then
    log "Updating $name..."
    git -C "$target_dir" pull --ff-only
  else
    log "Cloning $repo_url into $name..."
    rm -rf "$target_dir"
    git clone "$repo_url" "$target_dir"
  fi

  if [[ ! -d "$target_dir/.git" ]]; then
    echo "ERROR: clone/update failed for $repo_url"
    exit 1
  fi
}

need_cmd git
need_cmd docker
docker compose version >/dev/null 2>&1 || {
  echo "Docker Compose plugin not available."
  exit 1
}

log "Deploy directory: $DEPLOY_DIR"

clone_or_update "$API_REPO_URL"   "$DEPLOY_DIR/$API_DIR"
clone_or_update "$FRONT_REPO_URL" "$DEPLOY_DIR/$FRONT_DIR"

if [[ ! -f "$COMPOSE_FILE" ]]; then
  echo "ERROR: docker-compose.yml not found in $DEPLOY_DIR"
  exit 1
fi

if [[ ! -f "$ENV_FILE" ]]; then
  log "WARNING: .env not found. Create it before running in prod."
fi

log "Starting SYNK with docker compose..."
cd "$DEPLOY_DIR"

docker compose up -d --build

log "Containers status:"
docker compose ps

log "Done."
