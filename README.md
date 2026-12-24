# metamorphe-scan

Scan automatique des sources de [M├®taMorphe](https://metamorphe.vercel.app/) toutes les 30 minutes.

Ce d├®p├┤t est **public** pour que GitHub Actions soit gratuit et sans limite de minutes.
Il ne contient que le workflow : le code et les donn├®es du site restent dans le d├®p├┤t priv├®
`metamorphe-labs/metamorphe`, qui reste priv├®.

- Workflow : `.github/workflows/scan.yml` (cron `7,37 * * * *`, ou `Run workflow`)
- Secrets requis : `DEPLOY_KEY` (cl├® de d├®ploiement SSH en ├®criture sur le d├®p├┤t du site),
  `GIT_EMAIL` (e-mail de commit accept├® par Vercel). Voir l'en-t├¬te du workflow.
- Garde-fou : `ci/keepalive.sh` pousse un commit vide tous les 30 jours, car GitHub
  d├®sactive les crons d'un d├®p├┤t public apr├¿s 60 jours sans activit├®.

Aucun secret n'est visible dans ce d├®p├┤t : les secrets Actions sont chiffr├®s et un fork
ne peut pas les lire (le workflow n'a pas de d├®clencheur `pull_request`).
