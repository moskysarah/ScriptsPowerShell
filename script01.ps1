$maData = Get-Date
$jourAnnee = $maData.DayOfYear
$nomJour = $maData.ToString("ddd")
$annee = $maData.Year

Write-Host "---- RAPPORT DE DATE ----" -ForegroundColor Cyan

Write-Host "Aujourd'hui nous sommes un $nomJour."
Write-Host "C'est le jour numéro $jourAnnee de l'année $annee."

# Calcul des jours restants
$jourRestants = 365 - $jourAnnee
$anneeSuivante = $annee + 1

Write-Host "Il reste environ $jourRestants jours avant $anneeSuivante." -ForegroundColor Yellow