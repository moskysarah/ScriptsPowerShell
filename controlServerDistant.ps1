# Pour me connecter en direct sur un serveur distant :
Enter-PSSession -ComputerName "Serveur-Compta-01"

# Ou pour envoyer un ordre à 50 serveurs en même temps :
Invoke-Command -ComputerName "Serveur01", "Serveur02", "Serveur03" -ScriptBlock { Restart-Service -Name "Spooler" }