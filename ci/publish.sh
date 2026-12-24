#!/usr/bin/env bash
# Pousse les fichiers generes par le scan sur le depot prive du site.
# En cas de push concurrent (scan du PC, commit manuel), on repart de la tete
# distante et on ne remplace QUE les fichiers generes : aucune autre
# modification n'est jamais annulee.
set -u
BRANCH="${SITE_BRANCH:-main}"
FILES="data.js icons.js news.js maj.js scripts/morphe-raw"

git config user.name 'SatanMerde'
git config user.email "216173197+SatanMerde@users.noreply.github.com"
git config core.autocrlf false

git add -A -- $FILES
if git diff --cached --quiet; then
  echo "Aucun changement a publier"
  exit 0
fi

SAVE=$(mktemp -d)
for f in $FILES; do
  [ -e "$f" ] && cp -r --parents "$f" "$SAVE"/
done

for i in 1 2 3; do
  git fetch --quiet --depth 1 origin "$BRANCH"
  git reset --quiet --hard "origin/$BRANCH"
  cp -r "$SAVE"/. .
  git add -A -- $FILES
  if git diff --cached --quiet; then
    echo "Rien a publier apres mise a jour"
    exit 0
  fi
  git commit --quiet -m "chore: automatic source scan $(date -u '+%Y-%m-%d %H:%M') UTC [gh]"
  if git push --quiet origin "HEAD:$BRANCH"; then
    echo "Publie : $(git log -1 --format='%h %s')"
    exit 0
  fi
  echo "Push refuse (tentative $i/3), nouvel essai dans 10 s"
  sleep 10
done
echo "Push impossible"
exit 1
