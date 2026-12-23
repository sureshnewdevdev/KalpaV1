@echo off
setlocal

cd /d "%~dp0"   
   
set /p "COMMIT_MESSAGE=Enter commit comment: "

if "%COMMIT_MESSAGE%"=="" (
    echo Commit comment cannot be empty.
    pause
    exit /b 1
)

echo.
echo Checking in all changed files...
git add -A
if errorlevel 1 (
    echo Failed to stage the files.
    pause
    exit /b 1
)

echo.
echo Creating commit...
git commit -m "%COMMIT_MESSAGE%"
if errorlevel 1 (
    echo Failed to create the commit. There may be no changes to commit.
    pause
    exit /b 1
)

for /f "delims=" %%B in ('git branch --show-current') do set "BRANCH=%%B"

if "%BRANCH%"=="" (
    echo Could not determine the current Git branch.
    pause
    exit /b 1
)

echo.
echo Pushing %BRANCH% to GitHub...
git push origin "%BRANCH%"
if errorlevel 1 (
    echo Failed to push the changes.
    pause
    exit /b 1
)

echo.
echo Changes committed and pushed successfully.
pause
endlocal
