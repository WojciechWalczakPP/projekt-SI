@echo off
chcp 65001 >nul
setlocal

if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist app.spec del /q app.spec

if exist ".venv\Scripts\python.exe" (
    set "PY=.venv\Scripts\python.exe"
) else (
    set "PY=python"
)

if exist "requirements.txt" (
    "%PY%" -m pip install -r requirements.txt
)
"%PY%" -m pip show pyinstaller >nul 2>&1 || "%PY%" -m pip install pyinstaller

"%PY%" -m PyInstaller --clean --noconfirm --onedir --windowed ^
  --collect-all clipspy ^
  --collect-all cffi ^
  --hidden-import=_cffi_backend ^
  --name app ^
  app.py

copy /Y facts.clp dist\app\ >nul
copy /Y rules.clp dist\app\ >nul
copy /Y zasoby.json dist\app\ >nul

if exist build rmdir /s /q build
if exist app.spec del /q app.spec

echo.
echo Build znajduje się w folderze: dist\app\
pause