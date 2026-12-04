#!/usr/bin/env bash
atelier=/srv/atelier
for scan in badge facture plan permis; do
  echo "Scan : $scan"
  fichier=$atelier/scans/$scan.pdf
  if [ -f "$fichier" ]; then
    echo "  -> arrive"
  fi
done
echo "Controle termine"
