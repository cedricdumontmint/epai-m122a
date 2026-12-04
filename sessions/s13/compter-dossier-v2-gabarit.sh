#!/usr/bin/env bash
# compter-dossier.sh
# But : demander un dossier, puis compter ses fichiers
# Auteur : ___
# Date : ___
atelier=/srv/atelier
echo "Compteur de fichiers"
___ -p "Quel dossier ? " dossier
if [ -d "$atelier/$___" ]; then
  nombre=$(ls $atelier/$___ | wc -l)
  echo "Nombre de fichiers dans $dossier : $___"
else
  echo "Erreur : le dossier $___ n'existe pas"
  exit 1
___
