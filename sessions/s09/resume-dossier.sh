#!/usr/bin/env bash
atelier=/srv/atelier
dossier=$1
nombre=$(ls $atelier/$dossier | wc -l)
echo "Maison : $HOME"
echo "Dossier : $dossier"
echo "Nombre : $nombre"
dossier=devis
echo 'Autre : $dossier'
echo "Autre : $dossier"
