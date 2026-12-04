# Lab du m122a : le serveur de l'atelier

Un petit serveur Linux dans Docker, `atelier-srv` : **Bash 5.2**, **PowerShell 7** (`pwsh`), **cron**
et les outils GNU habituels. Il contient l'atelier fictif de la **Menuiserie Dubois SA** : 37 petits
fichiers (devis, factures, photos, notes, scans, fichiers temporaires, un journal). Rien à installer
d'autre que Docker ; aucun mot de passe.

L'image est construite pour **amd64 et arm64** ; seule **arm64** (Linux arm64, Apple Silicon) a été
testée, **amd64** (PC, Mac Intel) n'a **pas été testé**.

## Démarrer

Dans le dossier `labs` du cours :

```bash
docker compose up -d --build   # 1re fois : construit l'image (quelques minutes, connexion Internet)
docker compose up -d           # les fois suivantes
```

Entrer dans le serveur, en Bash ou en PowerShell :

```bash
docker compose exec --user apprenti atelier bash
docker compose exec --user apprenti atelier pwsh
```

L'invite Bash affiche `apprenti@atelier-srv:~$`, celle de PowerShell `PS /home/apprenti>`. On sort avec
`exit`.

## Arrêter

```bash
docker compose stop            # arrête le serveur (tout est conservé)
docker compose start           # le relance
docker compose down            # supprime le conteneur (l'atelier et ~/travaux sont conservés)
```

## Remettre l'atelier à neuf

Si vous avez supprimé ou abîmé des fichiers de l'atelier pendant un exercice, **dans le serveur** :

```bash
atelier-reset
```

L'atelier est régénéré à l'identique (mêmes noms, mêmes contenus, mêmes tailles). Cette commande ne
touche ni à `~/travaux` ni à `~/essai`. Pour effacer **aussi** le volume Docker de l'atelier (il sera
régénéré au prochain lancement) : `docker compose down -v`.

## Où se trouvent les choses

| Dans le serveur | Sur votre ordinateur | À quoi ça sert |
|-----------------|----------------------|----------------|
| `~/travaux/` | `labs/travaux/` | **vos scripts** : écrivez-les avec votre éditeur habituel, lancez-les dans le serveur |
| `/srv/atelier/` | (volume Docker) | l'atelier fictif : `devis/`, `factures/`, `photos/`, `notes/`, `scans/`, `tmp/`, `sauvegardes/`, `journal.txt` |

La variable `ATELIER` contient `/srv/atelier` (dans Bash : `$ATELIER` ; dans PowerShell : `$env:ATELIER`).

## Ce qui est conservé, ce qui ne l'est pas

| Opération | `/srv/atelier` | `~/travaux` | crontab, fichiers dans le reste de `~` |
|-----------|----------------|-------------|----------------------------------------|
| `stop` / `start` / `restart` | conservé | conservé | conservés |
| `down` | conservé | conservé | **perdus** (le conteneur est recréé) |
| `down -v` | **perdu** (régénéré au lancement) | conservé | **perdus** |

Gardez donc vos scripts dans `~/travaux` : c'est le seul dossier de votre espace personnel qui survit à `down`.

## Comptes et outils

- `apprenti` : vous. Pas d'administrateur ni de `sudo` : le cours n'en a pas besoin.
- Fuseau horaire `Europe/Zurich`, langue `fr_CH.UTF-8` (les dates de `ls -l` et de `date` sont en français).
- Outils : `bash`, `pwsh`, `cron` / `crontab`, `find`, `grep`, `sed`, `awk`, `sort`, `tar`, `zip`, `tree`,
  `nano`, `vim`. Pas de `systemd`, pas de `man`, pas de courrier (aucune sortie de cron n'est envoyée).

## Contenu du dossier

- `docker-compose.yml` : le service `atelier` (projet `m122a`, image `m122a-atelier:1`)
- `Dockerfile` : l'image : Debian, outils, PowerShell 7 (archive officielle vérifiée par SHA-256)
- `entrypoint.sh` : génère l'atelier au premier lancement, puis démarre `cron`
- `init/atelier-seed.sh` : génère l'atelier fictif (reproductible, sans hasard) ; `init/atelier-reset` le remet à neuf
- `travaux/` : vos scripts
