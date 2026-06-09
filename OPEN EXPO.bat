@echo off
cd /d "%~dp0"
echo.
echo  Settle - Dev local (Expo Go = UI seulement, pas de dictee)
echo  TestFlight / dictée = build EAS — voir docs\TESTFLIGHT.md
echo  iPhone et PC doivent etre sur le meme WiFi.
echo.
npx expo start --lan --clear
