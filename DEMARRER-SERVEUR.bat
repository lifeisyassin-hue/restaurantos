@echo off
setlocal enabledelayedexpansion
title RestaurantOS — Serveur Local (données PC)
color 0A
cls
echo.
echo  ╔══════════════════════════════════════════════════╗
echo  ║     RestaurantOS — Serveur Local v2.0            ║
echo  ║     Toutes les données sauvegardées sur ce PC    ║
echo  ╚══════════════════════════════════════════════════╝
echo.

:: Vérifier Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERREUR] Node.js non installé !
    echo  Téléchargez depuis : https://nodejs.org
    pause
    exit /b 1
)

:: Installer les modules si nécessaire
if not exist "local-server\node_modules" (
    echo  Installation des modules npm...
    cd local-server && npm install --production --silent && cd ..
    echo  [OK] Modules installés
    echo.
)

:: Créer les dossiers de données
if not exist "data" mkdir data
if not exist "data\backups" mkdir data\backups

:: Afficher l'IP locale
echo  Adresse IP de ce PC :
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"Adresse IPv4" ^| findstr /v "127"') do (
    set IP=%%a
    set IP=!IP: =!
    echo    http://!IP!:3000  ← réseau local
)
echo.
echo  Données sauvegardées dans : %CD%\data\restaurantos.json
echo  Backups automatiques dans  : %CD%\data\backups\
echo.
echo  ──────────────────────────────────────────────────────
echo  Interface cloud : ouvrez votre URL Railway/Render
echo  puis cliquez le bouton ⚙️ pour entrer l'adresse tunnel
echo  ──────────────────────────────────────────────────────
echo.
echo  Ctrl+C pour arrêter
echo.

node local-server\server.js

pause
