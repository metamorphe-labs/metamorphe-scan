#!/usr/bin/env bash
# Lance le scan dans le dossier du site.
# Les logos (scraping Play Store) sont lents : scan complet toutes les 3 h
# (passage de HH:07 quand HH est un multiple de 3, ou lancement manuel "full"),
# scan rapide sans logos le reste du temps.
set -eu
h=$((10#$(date -u +%H)))
m=$((10#$(date -u +%M)))
ARGS="--no-icons"
if [ "${FULL:-false}" = "true" ] || { [ $((h % 3)) -eq 0 ] && [ "$m" -lt 30 ]; }; then
  ARGS=""
fi
echo "Mode : ${ARGS:-complet}"
node scripts/update-morphe.js $ARGS
