#!/usr/bin/env bash
# devine-while.sh : à lire AVANT de le lancer
reste=3
while [ "$reste" -gt 0 ]; do
  echo "Il reste $reste"
  reste=$((reste - 1))
done
echo "Decollage"
