#!/usr/bin/env bash
# verifier-dossier.sh
# But : dire si un dossier de l'atelier existe
# Auteur : Prénom Nom
# Date : 2026-12-07
atelier=/srv/atelier
dossier=$1
if [ -d "$atelier/$dossier" ]; then
  echo "Le dossier $dossier existe"
else
  echo "Erreur : le dossier $dossier n'existe pas"
  exit 1
fi
echo "Fin du script"
