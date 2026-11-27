#!/usr/bin/env bash
# GitHub desactive les crons d'un depot public apres 60 jours sans activite.
# Ce depot ne recoit jamais de commit : on en ajoute un vide tous les 30 jours.
set -u
last=$(git log -1 --format=%ct)
age_days=$(( ( $(date +%s) - last ) / 86400 ))
echo "Dernier commit de ce depot : il y a ${age_days} jour(s)"
if [ "$age_days" -ge 30 ]; then
  git config user.name 'github-actions[bot]'
  git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
  git commit --allow-empty -m "chore: keepalive (schedule)"
  git push || echo "Keepalive non pousse, nouvel essai au prochain passage"
fi
exit 0
