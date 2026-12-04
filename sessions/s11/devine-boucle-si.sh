#!/usr/bin/env bash
# devine-boucle-si.sh : à lire AVANT de le lancer
seuil=10
for taille in 120 8 10 45; do
  if [ "$taille" -gt "$seuil" ]; then
    echo "$taille Ko : gros"
  fi
done
echo "Tri termine"
