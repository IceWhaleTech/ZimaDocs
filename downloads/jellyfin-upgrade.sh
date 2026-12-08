#!/usr/bin/env bash
#
# Jellyfin (NVIDIA GPU) upgrade script — ZimaOS
# Upgrade path: 10.10.6 → 10.10.7 → 10.11.11 → 12.4ubu2604-ls57
#
# Usage:
#   1. Save this script on the device, e.g. /tmp/jellyfin-upgrade.sh
#   2. sudo bash /tmp/jellyfin-upgrade.sh
#   3. It backs up config (incl. database) and the compose file first, then upgrades step by step.
#
# Note: 12.x performs an irreversible database migration on first start.
#       Let the script finish its backups before continuing.
#
set -euo pipefail

APP_DIR="/var/lib/casaos/apps/jellyfin-nvidia"
COMPOSE_FILE="$APP_DIR/docker-compose.yml"
IMAGE="linuxserver/jellyfin"
CONTAINER="jellyfin"
WEB_PORT="8097"

STEPS=( "10.10.7" "10.11.11" "12.4ubu2604-ls57" )

R=$'\033[31m'; G=$'\033[32m'; Y=$'\033[33m'; N=$'\033[0m'
info(){ echo -e "${G}[*]${N} $*"; }
warn(){ echo -e "${Y}[!]${N} $*"; }
die(){ echo -e "${R}[x]${N} $*" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || die "Please run with sudo: sudo bash $0"
command -v docker >/dev/null 2>&1 || die "docker not found"
docker compose version >/dev/null 2>&1 || die "docker compose (v2) not found"
[ -f "$COMPOSE_FILE" ] || die "Compose file not found: $COMPOSE_FILE"

# Current version is read from the running container (not the compose file),
# so a stale image line in the compose won't cause a wrong skip.
CUR_IMG=$(docker inspect "$CONTAINER" --format '{{.Config.Image}}' 2>/dev/null || true)
CUR_TAG=$(printf '%s' "$CUR_IMG" | sed -E 's/^[^:]*:([^@]*).*/\1/')
info "Current running version: ${CUR_TAG:-unknown}"

TS=$(date +%Y%m%d-%H%M%S)
cp -a "$COMPOSE_FILE" "$COMPOSE_FILE.bak-$TS"
info "Compose backed up → $COMPOSE_FILE.bak-$TS"

CONFIG_SRC=$(docker inspect "$CONTAINER" --format '{{range .Mounts}}{{if eq .Destination "/config"}}{{.Source}}{{end}}{{end}}' 2>/dev/null || true)
if [ -n "$CONFIG_SRC" ] && [ -d "$CONFIG_SRC" ]; then
  tar -czf "${CONFIG_SRC}-backup-$TS.tar.gz" -C "$(dirname "$CONFIG_SRC")" "$(basename "$CONFIG_SRC")"
  info "Config backed up → ${CONFIG_SRC}-backup-$TS.tar.gz"
else
  warn "Could not locate the config dir; skipping data backup. Manually verify /DATA/AppData/<AppID>/config is backed up."
  read -rp "Manually backed up? (y/N) " ans; [[ "$ans" =~ ^[Yy]$ ]] || die "Cancelled"
fi

for TAG in "${STEPS[@]}"; do
  [ "$CUR_TAG" = "$TAG" ] && { info "Already on $TAG, skipping"; continue; }
  echo
  info "==== Upgrading to ${IMAGE}:${TAG} ===="
  sed -i -E "s|^([[:space:]]*image:[[:space:]]*${IMAGE}:)[^@ ]+.*|\1${TAG}|" "$COMPOSE_FILE"
  info "Image line now: $(grep -E '^[[:space:]]*image:' "$COMPOSE_FILE" | head -1)"
  docker pull "${IMAGE}:${TAG}" || die "Failed to pull ${TAG}"
  info "Recreating container…"
  docker compose -f "$COMPOSE_FILE" up -d --force-recreate || die "Recreate failed"
  info "Waiting for Jellyfin to be ready (large-library migration may take minutes)…"
  READY=0
  for _ in $(seq 1 120); do
    STATE=$(docker inspect "$CONTAINER" --format '{{.State.Status}}' 2>/dev/null || echo missing)
    if [ "$STATE" != "running" ]; then warn "Container state abnormal: $STATE (see: docker logs $CONTAINER)"; break; fi
    if curl -fsS "http://127.0.0.1:${WEB_PORT}/health" >/dev/null 2>&1; then READY=1; break; fi
    sleep 5
  done
  if [ "$READY" -eq 1 ]; then
    info "${TAG} ready ✓"; CUR_TAG="$TAG"
  else
    warn "${TAG} not ready within 10 minutes; check: docker logs $CONTAINER"
    read -rp "Continue to next step anyway? (y/N) " ans
    [[ "$ans" =~ ^[Yy]$ ]] || die "Stopped (currently at ${TAG})"
    CUR_TAG="$TAG"
  fi
done

echo
info "Done. Current image: $(grep -E '^[[:space:]]*image:' "$COMPOSE_FILE" | head -1)"
info "Once confirmed, you can clean up old images: docker image prune -a"
