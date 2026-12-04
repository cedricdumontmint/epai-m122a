#!/usr/bin/env bash
# compter-dossier.sh
# But : compter les fichiers du dossier donné au lancement
# Auteur : ___
# Date : ___
atelier=/srv/atelier
# Le dossier donné au lancement, rangé dans une variable
dossier=$___
nombre=$(ls $atelier/$___ | wc -l)
echo "Compteur de fichiers"
echo "Dossier : $___"
echo "Nombre de fichiers : $___"
