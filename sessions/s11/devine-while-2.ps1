#!/usr/bin/env pwsh
# devine-while-2.ps1 : à lire AVANT de le lancer
$N = 1
while ($N -le 3) {
  Write-Output "Tour $N"
  $N = $N + 1
}
Write-Output "Fini"
