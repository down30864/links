@echo off
setlocal EnableExtensions
title SolsticeProfit - Publish Link Hub to GitHub Pages
cd /d "%~dp0"

echo ================================================================
echo   SolsticeProfit - LINK HUB  =^>  GitHub Pages
echo ================================================================
echo.
echo  Pehle GitHub par khali repo banayein (README tick NA karein):
echo    Option A (recommended) :  repo name  links
echo    Option B (root site)   :  repo name  USERNAME.github.io
echo.
echo  Phir neeche repo ka URL paste karein, misal:
echo    https://github.com/USERNAME/links.git
echo.

set "REPO="
set /p "REPO=Repo URL (khali chhor kar exit): "
if "%REPO%"=="" goto :end

where git >nul 2>nul
if errorlevel 1 (
  echo.
  echo [ERROR] Git install nahi hai. https://git-scm.com/download/win se install karein.
  goto :end
)

if not exist ".git" (
  git init -b main
) else (
  git branch -M main
)

git config user.name "SolsticeProfit"
git config user.email "solsticeprofit@gmail.com"

git add -A
git commit -m "Update SolsticeProfit link hub" >nul 2>nul

git remote remove origin >nul 2>nul
git remote add origin "%REPO%"

echo.
echo Pushing to %REPO% ...
echo (GitHub login window aa sakti hai - sign in karein)
git push -u origin main
if errorlevel 1 (
  echo.
  echo [ERROR] Push nahi hua. Repo URL, internet aur GitHub login check karein.
  goto :end
)

echo.
echo DONE! Ab GitHub par:
echo   repo -^> Settings -^> Pages -^> Deploy from a branch -^> main -^> / (root) -^> Save
echo 1-2 minute baad site live hogi.
echo.

:end
pause
endlocal
