@echo off
rem Lanzador Windows para Opción recomendada: usar el lanzador (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0gestion-pagina-windows.ps1" %*
exit /b %ERRORLEVEL%
