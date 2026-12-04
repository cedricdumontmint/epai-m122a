#!/usr/bin/env bash
# alerte-tmp.sh
# But : dire s'il y a trop de fichiers dans tmp
# Auteur : ___
# Date : ___
atelier=/srv/atelier
dossier=tmp
seuil=5
nombre=$(ls $atelier/$dossier | wc -l)
if [ "$nombre" -___ "$seuil" ]; then
  echo "Alerte : $nombre fichiers (seuil : $seuil)"
else
  echo "Assez de place : $___ fichiers"
___
echo "Controle termine"
