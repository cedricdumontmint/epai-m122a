#!/usr/bin/env bash
atelier=/srv/atelier
facture=$1
if [ -f "$atelier/factures/$facture" ]; then
  echo "La facture $facture existe"
else
  echo "Erreur : la facture $facture n'existe pas"
  exit 1
fi
echo "Controle termine"
