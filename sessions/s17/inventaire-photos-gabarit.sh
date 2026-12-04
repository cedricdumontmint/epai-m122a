#!/usr/bin/env bash
# inventaire-photos.sh
# But : lister les photos de l'atelier et repérer les grosses
# Auteur : ___
# Date : ___
atelier=/srv/atelier
seuil=___
for f in $atelier/photos/*; do
  taille=$(wc -c < "$f")
  echo "$f : $___ octets"
  if [ "$taille" -___ "$seuil" ]; then
    echo "  ^ GROSSE"
  ___
___
