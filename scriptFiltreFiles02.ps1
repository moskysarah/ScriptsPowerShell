$dossierSource = "C:\Users\ADMIN\Desktop\MonDossierVrac"
$dossierImages = "C:\Users\ADMIN\Desktop\MonDossierVrac\Images"

# Étape 1 : Créer le dossier Images 
if (!(Test-Path $dossierImages)) { New-Item -ItemType Directory -Path $dossierImages }

# Étape 2 : Trouver tous les fichiers .jpg et les déplacer 
Get-ChildItem -Path $dossierSource -Filter "*.jpg" | Move-Item -Destination $dossierImages