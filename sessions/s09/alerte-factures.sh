#!/usr/bin/env bash
atelier=/srv/atelier
dossier=factures
seuil=6
nombre=$(ls $atelier/$dossier | wc -l)
if [ "$nombre" -gt "$seuil" ]; then
  echo "Alerte : $nombre factures (seuil : $seuil)"
else
  echo "Assez de place : $nombre factures"
fi
echo "Controle termine"
