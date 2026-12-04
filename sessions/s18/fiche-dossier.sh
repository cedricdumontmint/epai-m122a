#!/usr/bin/env bash
atelier=/srv/atelier
dossier=$1
if [ -d "$atelier/$dossier" ]; then
  nombre=$(ls $atelier/$dossier | wc -l)
  echo "Fiche : $dossier"
  echo "Contient $nombre fichiers"
else
  echo "Erreur : $dossier est introuvable"
  exit 1
fi
