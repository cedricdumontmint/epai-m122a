# m122a — Automatiser des procédures à l'aide de scripts

Dépôt du cours : **tous les supports** (théorie, présentations, exercices) sont
publiés ici, session après session. Le cours s'adresse à des débutants : on avance
lentement, une seule notion à la fois, avec beaucoup d'exercices.

## Pour commencer

Il faut **Git** et **Docker** sur votre ordinateur. Aucun compte GitHub n'est nécessaire.

Dans un terminal :

```
git clone https://github.com/cedricdumontmint/epai-m122a.git
cd epai-m122a/labs
docker compose up -d --build
```

Puis entrez dans le serveur de l'atelier, en Bash **ou** en PowerShell (au choix) :

```
docker compose exec --user apprenti atelier bash
docker compose exec --user apprenti atelier pwsh
```

On en sort avec `exit`. En fin de séance, pour éteindre le serveur (dans le dossier `labs`) :
`docker compose stop`.

La première fois, la construction du serveur prend quelques minutes. Les fois suivantes,
`docker compose up -d` suffit. Tout est expliqué pas à pas dans la **session 1**
(`sessions/s01/`).

## À chaque session

Dans le dossier `epai-m122a`, récupérez les nouveaux documents :

```
git pull
```

## Organisation

- `sessions/sNN/` — pour chaque session : théorie (PDF), présentation (HTML),
  exercices (PDF) et fichiers de départ
- `labs/` — le serveur de l'atelier (Docker Compose)
- `labs/travaux/` — **vos** fichiers : votre aide-mémoire (`aide-memoire.md`) et vos scripts

Ne modifiez pas les documents du cours : copiez-les dans `labs/travaux/` avant de les changer.
La façon de rendre vos travaux vous sera précisée par l'enseignant.

## Sessions publiées

- [`s01`](sessions/s01/)
- [`s02`](sessions/s02/)
- [`s03`](sessions/s03/)
- [`s04`](sessions/s04/)
- [`s05`](sessions/s05/)
- [`s06`](sessions/s06/)
- [`s07`](sessions/s07/)
- [`s08`](sessions/s08/)
- [`s09`](sessions/s09/)
- [`s10`](sessions/s10/)
- [`s11`](sessions/s11/)
- [`s12`](sessions/s12/)
- [`s13`](sessions/s13/)
- [`s14`](sessions/s14/)
- [`s15`](sessions/s15/)
- [`s16`](sessions/s16/)
- [`s17`](sessions/s17/)
- [`s18`](sessions/s18/)
