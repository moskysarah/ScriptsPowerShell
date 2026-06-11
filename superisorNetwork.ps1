# je liste des machines ou sites à surveiller
$Cibles = @("google.com", "LienVersUnServeurQuiExistePas.com")

Write-Host "--- VÉRIFICATION DU RÉSEAU EN COURS ---" -ForegroundColor Cyan

foreach ($Machine in $Cibles) {
    # je teste la connexion avec un seul ping (-Count 1)
    $Resultat = Test-Connection -ComputerName $Machine -Count 1 -Quiet

    if ($Resultat -eq $true) {
        Write-Host "[ONLINE] -> $Machine est joignable." -ForegroundColor Green
    } else {
        Write-Host "[OFFLINE] -> ATTENTION : $Machine ne répond pas !" -ForegroundColor Red
    }
}