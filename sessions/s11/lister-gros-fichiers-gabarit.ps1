#!/usr/bin/env pwsh
# lister-gros-fichiers.ps1
# But : lister les scans de plus de 10 Ko
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
$Seuil = ___
foreach ($F in Get-ChildItem $Atelier/scans) {
  $Taille = $F.Length
  if ($Taille -___ $Seuil) {
    Write-Output "$F : $___ octets"
  ___
___
Write-Output "Controle termine"
