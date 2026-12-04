#!/usr/bin/env bash
# devine-while-2.sh : à lire AVANT de le lancer
n=1
while [ "$n" -le 3 ]; do
  echo "Tour $n"
  n=$((n + 1))
done
echo "Fini"
