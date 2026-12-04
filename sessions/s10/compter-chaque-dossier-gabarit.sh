#!/usr/bin/env bash
# compter-chaque-dossier.sh
# But : compter les fichiers de chaque dossier de l'atelier
# Auteur : ___
# Date : ___
atelier=/srv/atelier
for ___ in devis factures photos ___ scans tmp; do
  nombre=$(ls $atelier/$dossier | wc -l)
  echo "$___ : $nombre"
___
