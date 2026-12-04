#!/usr/bin/env bash
# lister-gros-fichiers.sh
# But : lister les scans de plus de 10 Ko
# Auteur : ___
# Date : ___
atelier=/srv/atelier
seuil=___
for f in $atelier/scans/*; do
  taille=$(wc -c < "$f")
  if [ "$taille" -___ "$seuil" ]; then
    echo "$f : $___ octets"
  ___
___
echo "Controle termine"
