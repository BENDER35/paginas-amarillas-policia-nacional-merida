@echo off
REM Ejecuta el buscador en Windows. Sin argumentos: modo interactivo.
REM Ejemplos:  ejecutar-windows.bat --buscar comunidades
REM            ejecutar-windows.bat --listar --tipo persona
setlocal
cd /d "%~dp0"
if not exist publish\BuscadorPolNacMer.exe (
  call compilar-windows.bat
)
publish\BuscadorPolNacMer.exe --datos "%~dp0..\datos\contactos.csv" %*
endlocal
