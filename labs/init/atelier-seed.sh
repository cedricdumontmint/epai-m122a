#!/usr/bin/env bash
# atelier-seed.sh — génère le petit atelier fictif de Menuiserie Dubois SA (m122a).
#
# Usage   : atelier-seed.sh [--force]
# Variable: ATELIER  racine à générer (défaut : /srv/atelier)
#
# Contenu : 6 devis, 8 factures, 8 photos, 3 notes, 5 scans, 6 fichiers .tmp, un journal
# de 20 lignes et un dossier sauvegardes/ vide. Noms courts, sans espace, sans accent,
# sans majuscule.
#
# Le contenu est reproductible : tout est écrit en dur (aucun hasard, aucune dépendance à
# la date du jour). Les dates de modification des fichiers sont posées sur des valeurs
# fixes d'avril 2026 : `ls -l` donne donc toujours le même résultat, et aucun exercice du
# cours ne dépend de ces dates.
#
# Sans option, ne fait rien si l'atelier existe déjà. Avec --force, vide l'atelier
# (uniquement s'il porte le marqueur .seed-ok laissé par ce script) puis le régénère.
#
# Codes de sortie : 0 succès · 1 erreur · 2 mauvais usage
set -euo pipefail
umask 022
export TZ=Europe/Zurich     # les dates ci-dessous sont des heures locales suisses

ROOT="${ATELIER:-/srv/atelier}"
ROOT="${ROOT%/}"            # « /srv/atelier/ » devient « /srv/atelier »
MARQUEUR="$ROOT/.seed-ok"
FORCE=0

case "${1:-}" in
  "")        ;;
  --force)   FORCE=1 ;;
  *)         echo "Usage : ${0##*/} [--force]" >&2; exit 2 ;;
esac

# Racines refusées : la racine du système, un chemin relatif, un dossier système.
case "$ROOT" in
  ""|/|/bin|/boot|/dev|/etc|/home|/lib|/lib64|/opt|/proc|/root|/run|/sbin|/srv|/sys|/tmp|/usr|/var)
             echo "Racine refusée : '${ATELIER:-/srv/atelier}'" >&2; exit 2 ;;
  /*)        ;;
  *)         echo "La racine doit être un chemin absolu : '$ROOT'" >&2; exit 2 ;;
esac

if [ -e "$MARQUEUR" ]; then
  if [ "$FORCE" -eq 0 ]; then
    echo "L'atelier existe déjà dans $ROOT (atelier-reset le remet à neuf)."
    exit 0
  fi
  find "$ROOT" -mindepth 1 -delete
elif [ -d "$ROOT" ] && [ -n "$(ls -A "$ROOT")" ]; then
  echo "$ROOT n'est pas vide et n'a pas été créé par ce script : abandon." >&2
  exit 1
fi
mkdir -p "$ROOT"

# --- outils --------------------------------------------------------------------
# ecrire <chemin> <date AAAA-MM-JJ HH:MM> <ligne>... : petit fichier texte daté
ecrire() {
  local chemin="$ROOT/$1" date="$2"
  shift 2
  mkdir -p "${chemin%/*}"
  printf '%s\n' "$@" > "$chemin"
  touch -d "$date" -- "$chemin"
}

# remplir <chemin> <date> <octets> <texte> : fichier factice d'une taille EXACTE
# (le texte est répété ; le dernier octet est un retour à la ligne)
remplir() {
  local chemin="$ROOT/$1" date="$2" octets="$3" texte="$4"
  mkdir -p "${chemin%/*}"
  { { yes -- "$texte" || true; } | head -c "$(( octets - 1 ))"; printf '\n'; } > "$chemin"
  touch -d "$date" -- "$chemin"
}

# --- devis/ : 6 devis, 2 par mois (janvier, février, mars 2026) -------------------
# devis <fichier> <client (chantier)> <date> <montant> <statut>
devis() {
  ecrire "devis/devis-$1.txt" "$3 09:00" \
    "Client : $2" "Date : $3" "Montant : $4 CHF" "Statut : $5"
}
devis dupont   "Dupont (terrasse)"          2026-01-12  4850 "accepté"
devis muller   "Muller (cuisine)"           2026-01-27 12400 "envoyé"
devis pasquier "Pasquier (armoire d'entrée)" 2026-02-09  3200 "accepté"
devis seydoux  "Seydoux (escalier)"         2026-02-23  9800 "accepté"
devis castella "Castella (bureau)"          2026-03-05  7150 "refusé"
devis remy     "Remy (pergola)"             2026-03-19  5600 "envoyé"

# --- factures/ : 8 factures, 0401 à 0408 (avril 2026) ---------------------------
# facture <numéro> <client> <montant> <statut> <jour d'avril>
facture() {
  ecrire "factures/facture-$1.txt" "2026-04-$5 10:00" \
    "Facture : $1" "Client : $2" "Montant : $3 CHF" "Statut : $4"
}
facture 0401 Dupont   4850 "payée"    02
facture 0402 Pasquier 3200 "payée"    06
facture 0403 Seydoux  4900 "payée"    09
facture 0404 Gachet   1280 "payée"    13
facture 0405 Rime      760 "à payer"  16
facture 0406 Seydoux  4900 "à payer"  20
facture 0407 Menoud   2150 "à payer"  22
facture 0408 Cottier  1890 "payée"    27

# --- photos/ : 8 fausses photos, toutes en vrac, de tailles différentes -------------
# photo <nom> <octets>
photo() { remplir "photos/$1.jpg" "2026-04-15 14:30" "$2" "Photo factice - Menuiserie Dubois SA - $1"; }
photo cuisine-1   3200
photo cuisine-2   2800
photo escalier-1  4100
photo escalier-2  3900
photo escalier-3  4500
photo terrasse-1  5200
photo terrasse-2  4800
photo armoire-1   2400

# --- notes/ ----------------------------------------------------------------------
ecrire notes/bienvenue.txt "2026-03-30 08:00" \
  "Bienvenue à la Menuiserie Dubois SA !" \
  "Le serveur de l'atelier est à ta disposition." \
  "En cas de souci, demande à Marc."

ecrire notes/courses.txt "2026-04-14 16:20" \
  "colle à bois" "vis 4x40" "vis 5x60" "papier de verre" "vernis incolore" \
  "lasure chêne" "pinceaux" "charnières" "poignées" "ruban de masquage"

ecrire notes/idees.txt "2026-04-08 17:10" \
  "Idée 1 : un meuble sur mesure pour l'entrée" \
  "Idée 2 : proposer des étagères en kit" \
  "Idée 3 : photographier chaque chantier fini"

# --- scans/ : 5 fichiers de tailles très différentes (1 Ko = 1024 octets) ----------
# scan <nom> <octets>
scan() { remplir "scans/$1.pdf" "2026-04-17 11:45" "$2" "Scan factice - Menuiserie Dubois SA - $1"; }
scan badge       1024
scan ticket      4096
scan contrat    30720
scan plan      204800
scan catalogue 2097152

# --- tmp/ : 6 fichiers temporaires -----------------------------------------------
for nom in brouillon-1 brouillon-2 essai-1 essai-2 cache-1 cache-2; do
  ecrire "tmp/$nom.tmp" "2026-04-21 18:00" "Fichier temporaire : $nom"
done

# --- sauvegardes/ : vide au départ -----------------------------------------------
mkdir -p "$ROOT/sauvegardes"

# --- journal.txt : 20 lignes « AAAA-MM-JJ HH:MM nom action fichier » ---------------
ecrire journal.txt "2026-04-24 16:45" \
  "2026-04-20 07:42 marc.dubois OPEN devis/devis-dupont.txt" \
  "2026-04-20 08:15 sophie.dubois OPEN factures/facture-0401.txt" \
  "2026-04-20 08:31 sophie.dubois SAVE factures/facture-0401.txt" \
  "2026-04-20 09:05 jerome.ruffieux OPEN photos/escalier-1.jpg" \
  "2026-04-20 10:20 lea.bapst OPEN photos/cuisine-1.jpg" \
  "2026-04-21 07:50 marc.dubois OPEN devis/devis-seydoux.txt" \
  "2026-04-21 08:40 sophie.dubois OPEN devis/devis-pasquier.txt" \
  "2026-04-21 09:12 jerome.ruffieux SAVE notes/courses.txt" \
  "2026-04-21 11:03 sophie.dubois SAVE factures/facture-0402.txt" \
  "2026-04-21 14:25 lea.bapst SAVE photos/cuisine-2.jpg" \
  "2026-04-22 08:05 sophie.dubois OPEN factures/facture-0403.txt" \
  "2026-04-22 08:58 jerome.ruffieux DELETE tmp/brouillon-1.tmp" \
  "2026-04-22 10:47 marc.dubois SAVE devis/devis-remy.txt" \
  "2026-04-22 15:30 lea.bapst OPEN photos/terrasse-1.jpg" \
  "2026-04-23 07:35 jerome.ruffieux OPEN notes/courses.txt" \
  "2026-04-23 09:20 sophie.dubois SAVE factures/facture-0405.txt" \
  "2026-04-23 11:10 jerome.ruffieux DELETE tmp/essai-1.tmp" \
  "2026-04-24 08:00 sophie.dubois OPEN factures/facture-0406.txt" \
  "2026-04-24 10:15 marc.dubois OPEN factures/facture-0408.txt" \
  "2026-04-24 16:45 sophie.dubois SAVE factures/facture-0408.txt"

# --- dates des dossiers (fixes, comme celles des fichiers) -------------------------
touch -d "2026-04-28 08:00" -- "$MARQUEUR"
find "$ROOT" -type d -exec touch -d "2026-04-28 08:00" -- {} +

nb_fichiers=$(find "$ROOT" -type f ! -name .seed-ok | wc -l)
nb_lignes=$(wc -l < "$ROOT/journal.txt")
echo "Atelier généré dans $ROOT : $nb_fichiers fichiers, $nb_lignes lignes de journal."
