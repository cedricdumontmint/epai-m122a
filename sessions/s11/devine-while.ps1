#!/usr/bin/env pwsh
# devine-while.ps1 : à lire AVANT de le lancer
$Reste = 3
while ($Reste -gt 0) {
  Write-Output "Il reste $Reste"
  $Reste = $Reste - 1
}
Write-Output "Decollage"
