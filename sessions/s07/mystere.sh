#!/usr/bin/env bash
# mystere.sh : ne l'ouvrez qu'après l'avoir lancé
dossier=notes
nombre=$(ls /srv/atelier/$dossier | wc -l)
echo "Bonjour"
echo "Nombre de fichiers : $nombre"
echo "Au revoir"
