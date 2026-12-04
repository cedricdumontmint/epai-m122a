#!/usr/bin/env pwsh
# devine-boucle-si.ps1 : à lire AVANT de le lancer
$Seuil = 10
foreach ($Taille in 120,8,10,45) {
  if ($Taille -gt $Seuil) {
    Write-Output "$Taille Ko : gros"
  }
}
Write-Output "Tri termine"
