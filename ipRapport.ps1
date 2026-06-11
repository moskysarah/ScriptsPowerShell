# Boucle qui va tester les adresses IP de 1 à 20 sur ton réseau local
1..20 | ForEach-Object {
    $IP = "192.168.1.$_" # /!\ Adapte le "192.168.1" selon l'adresse de ta box
    if (Test-Connection -ComputerName $IP -Count 1 -Quiet) {
        Write-Host "[TROUVÉ] L'appareil avec l'IP $IP est connecté au réseau !" -ForegroundColor Green
    }
}