#!/usr/bin/env pwsh
# inventaire-photos.ps1
# But : lister les photos de l'atelier et repérer les grosses
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
$Seuil = ___
foreach ($F in Get-ChildItem $Atelier/photos) {
  $Taille = $F.Length
  Write-Output "$F : $___ octets"
  if ($Taille -___ $Seuil) {
    Write-Output "  ^ GROSSE"
  ___
___
