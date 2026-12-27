@echo off
rem Uploads the Dragon Quest Enhanced series page to your GitHub repo sackchief/dragon-quest-enhanced.
rem   - installs Git for Windows and the GitHub command line tool if needed (winget)
rem   - rebuilds this folder's history from history.bundle (anonymous: dragon-quest-enhanced)
rem   - asks you to sign in to GitHub in your browser (first time only)
rem   - creates the repo (private) if it doesn't exist and uploads the page
rem   - while the repo is private, asks whether to make it public (nothing changes unless you say Y)
rem Run it again after an update to upload the new history.
setlocal
cd /d "%~dp0"
set OWNER=sackchief
set REPO=dragon-quest-enhanced
set GIT=C:\Program Files\Git\cmd\git.exe
set GH=C:\Program Files\GitHub CLI\gh.exe

if not exist "%GIT%" (
  echo Installing Git for Windows...
  winget install --id Git.Git -e --silent --accept-source-agreements --accept-package-agreements
)
if not exist "%GH%" (
  echo Installing the GitHub command line tool...
  winget install --id GitHub.cli -e --silent --accept-source-agreements --accept-package-agreements
)
if not exist "%GIT%" ( echo Git could not be installed. Get it from https://git-scm.com and run this again. & goto fail )
if not exist "%GH%" ( echo The GitHub tool could not be installed. Get it from https://cli.github.com and run this again. & goto fail )
set PATH=C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;%PATH%

if not exist history.bundle ( echo history.bundle is missing from this folder. & goto fail )
echo.
echo == Rebuilding the history from history.bundle (your files are not changed)
if exist .git rmdir /s /q .git
"%GIT%" init -q -b main || goto fail
"%GIT%" config core.autocrlf false
"%GIT%" config user.name dragon-quest-enhanced
"%GIT%" config user.email dragon-quest-enhanced@users.noreply.invalid
"%GIT%" fetch -q history.bundle "+refs/heads/main:refs/heads/bundle-main" || goto fail
"%GIT%" reset -q bundle-main || goto fail
"%GIT%" branch -q -D bundle-main
echo Authors in the history (should only be dragon-quest-enhanced):
"%GIT%" log --all --format="   %%an <%%ae>" | sort /unique

echo.
echo == Signing in to GitHub
"%GH%" auth status -h github.com >nul 2>&1
if errorlevel 1 (
  echo A browser window will open: copy the one-time code shown here into it and approve.
  "%GH%" auth login -h github.com -p https -w || goto fail
)
"%GH%" auth setup-git -h github.com || goto fail

echo.
echo == The repo %OWNER%/%REPO%
"%GH%" repo view %OWNER%/%REPO% --json visibility -q .visibility >nul 2>&1
if errorlevel 1 (
  echo Creating it as PRIVATE ^(you'll be asked about making it public below^)...
  "%GH%" repo create %OWNER%/%REPO% --private || goto fail
)
"%GH%" repo edit %OWNER%/%REPO% --description "The Nintendo DS Dragon Quest games as native PC games, built from your own cartridges: DQIX Enhanced, DQIV Enhanced and more." --add-topic dragon-quest --add-topic nintendo-ds --add-topic static-recompilation --add-topic pc-port --enable-wiki=false --enable-issues=false >nul 2>&1

echo.
echo == Uploading
"%GIT%" remote remove origin >nul 2>&1
"%GIT%" remote add origin https://github.com/%OWNER%/%REPO%.git || goto fail
"%GIT%" push -u origin main --force || goto fail

echo.
echo == Who can see it
set "VIS="
for /f "usebackq delims=" %%v in (`gh repo view %OWNER%/%REPO% --json visibility -q .visibility`) do set "VIS=%%v"
if /i "%VIS%"=="PUBLIC" ( echo    public: anyone can see it & goto visdone )
echo    private: only you and the people you add can see it.
echo    The page links to the games, so make it public when they are.
choice /c YN /n /m "   Make %OWNER%/%REPO% public now? [Y/N] "
if errorlevel 2 ( echo    It stays private. Run this again to make it public later. & goto visdone )
"%GH%" repo edit %OWNER%/%REPO% --visibility public --accept-visibility-change-consequences || goto fail
set "VIS=PUBLIC"
echo    It is public now.
:visdone

echo.
echo Done: https://github.com/%OWNER%/%REPO%
echo To show it at the top of your GitHub profile: on your profile page, Customize your pins, and tick %REPO%.
pause
exit /b 0

:fail
echo.
echo Stopped - nothing else was changed. Send Claude the text above if it isn't clear why.
pause
exit /b 1
