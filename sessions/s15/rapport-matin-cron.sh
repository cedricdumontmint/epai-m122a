#!/usr/bin/env bash
# rapport-matin-cron.sh
# But : afficher le rapport du matin pour Jerome (marche aussi sous cron)
# Auteur : Prénom Nom
# Date : 2026-12-21
nom="Jerome"
dossier="devis"
# Le nombre de fichiers du dossier, rangé dans une variable
nombre=$(ls /srv/atelier/$dossier | wc -l)
echo "Rapport du matin pour $nom"
echo "Date :"
date
echo "Utilisateur : $(whoami)"
echo "Dossier compte : $dossier"
echo "Nombre de fichiers : $nombre"
