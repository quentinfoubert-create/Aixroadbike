#!/bin/bash
# Lance StreetRide sur http://localhost:8765 (nécessaire pour Strava)
cd "$(dirname "$0")"
(sleep 1; open "http://localhost:8765/index.html") &
python3 -m http.server 8765
