# 1. On récupère uniquement le disque C:
$disqueC = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"

# 2. On convertit la taille et l'espace libre en GigaOctets (arrondi à 2 chiffres après la virgule)
$tailleGB = [Math]::Round($disqueC.Size / 1GB, 2)
$libreGB = [Math]::Round($disqueC.FreeSpace / 1GB, 2)

# 3. On calcule le pourcentage d'espace libre restant
$pourcentageLibre = [Math]::Round(($libreGB / $tailleGB) * 100, 2)

# 4. Affichage du rapport à l'écran
Write-Host "--- RAPPORT DU DISQUE C: ---" -ForegroundColor Cyan
Write-Host "Taille totale : $tailleGB GB"
Write-Host "Espace libre  : $libreGB GB ($pourcentageLibre % libre)"

# 5. Alerte si l'espace est inférieur à 15%
if ($pourcentageLibre -lt 15) {
    Write-Host "ATTENTION : L'espace disque est critique !" -ForegroundColor Red
} else {
    Write-Host "Tout va bien, pas de panique." -ForegroundColor Green
}