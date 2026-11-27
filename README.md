# metamorphe-scan

Scan automatique des sources de [MétaMorphe](https://metamorphe.vercel.app/) toutes les 30 minutes.

Ce dépôt est **public** pour que GitHub Actions soit gratuit et sans limite de minutes.
Il ne contient que le workflow : le code et les données du site restent dans le dépôt privé
`SatanMerde/metamorphe`, qui reste privé.

- Workflow : `.github/workflows/scan.yml` (cron `7,37 * * * *`, ou `Run workflow`)
- Secrets requis : `DEPLOY_KEY` (clé de déploiement SSH en écriture sur le dépôt du site),
  `GIT_EMAIL` (e-mail de commit accepté par Vercel). Voir l'en-tête du workflow.
- Garde-fou : `ci/keepalive.sh` pousse un commit vide tous les 30 jours, car GitHub
  désactive les crons d'un dépôt public après 60 jours sans activité.

Aucun secret n'est visible dans ce dépôt : les secrets Actions sont chiffrés et un fork
ne peut pas les lire (le workflow n'a pas de déclencheur `pull_request`).
