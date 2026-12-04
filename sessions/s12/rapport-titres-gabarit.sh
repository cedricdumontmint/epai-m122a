#!/usr/bin/env bash
# rapport-titres.sh
# But : un titre différent pour chaque partie du rapport
# Auteur : ___
# Date : ___
afficher_titre() {
  titre=$___
  echo "=== $titre ==="
}
atelier=/srv/atelier
afficher_titre "Devis"
ls $atelier/devis | wc -l
afficher_titre "___"
ls $atelier/factures | wc -l
