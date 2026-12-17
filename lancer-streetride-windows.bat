@echo off
REM Lance StreetRide sur http://localhost:8765 (nécessaire pour Strava)
cd /d "%~dp0"
start "" http://localhost:8765/index.html
python -m http.server 8765 || py -m http.server 8765 || (echo Python n'est pas installe : installez-le depuis le Microsoft Store puis relancez. & pause)
