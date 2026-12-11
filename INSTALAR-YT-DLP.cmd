@echo off
setlocal
cd /d "%~dp0"
if not exist "tools" mkdir "tools"
echo Descargando yt-dlp.exe (ultima version oficial de GitHub)...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe -OutFile tools\yt-dlp.exe"
if exist "tools\yt-dlp.exe" (
  echo.
  echo Listo: tools\yt-dlp.exe
  "tools\yt-dlp.exe" --version
  echo Reinicia el panel para que lo tome.
) else (
  echo No se pudo descargar yt-dlp.exe. Revisa la conexion a internet.
)
echo.
echo Si YouTube deja de andar, volve a ejecutar este archivo para actualizar yt-dlp.
pause
