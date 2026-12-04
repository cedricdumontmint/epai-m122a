#!/usr/bin/env pwsh
# devine-path.ps1 : à lire AVANT de le lancer
Write-Output "Avant : $env:PATH"
$env:PATH = "/home/apprenti/bin:" + $env:PATH
Write-Output "Apres : $env:PATH"
