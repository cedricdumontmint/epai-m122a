#!/usr/bin/env bash
# compter-dossier.sh
# But : demander un dossier, puis compter ses fichiers
# Auteur : Prénom Nom
# Date : 2027-01-11
atelier=/srv/atelier
echo "Compteur de fichiers"
read -p "Quel dossier ? " dossier
if [ -d "$atelier/$dossier" ]; then
  nombre=$(ls $atelier/$dossier | wc -l)
  echo "Nombre de fichiers dans $dossier : $nombre"
else
  echo "Erreur : le dossier $dossier n'existe pas"
  exit 1
fi
