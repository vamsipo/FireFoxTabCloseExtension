@echo off
echo Packaging Firefox Extension: Tab Close on Escape
echo.

REM Check if icons exist
if not exist icons\icon-48.png (
    echo Warning: icons\icon-48.png is missing. Please create it before distributing.
)
if not exist icons\icon-96.png (
    echo Warning: icons\icon-96.png is missing. Please create it before distributing.
)

REM Create a temporary directory for packaging
mkdir temp_package
echo Copying files to temporary directory...

REM Copy all necessary files
copy manifest.json temp_package\
copy background.js temp_package\
copy content.js temp_package\
mkdir temp_package\icons
if exist icons\icon-48.png copy icons\icon-48.png temp_package\icons\
if exist icons\icon-96.png copy icons\icon-96.png temp_package\icons\

echo.
echo Creating zip file...

REM Create the zip file (requires PowerShell)
powershell -Command "Compress-Archive -Path temp_package\* -DestinationPath 'tab-close-on-escape.zip' -Force"

REM Rename to .xpi
if exist tab-close-on-escape.xpi del tab-close-on-escape.xpi
ren tab-close-on-escape.zip tab-close-on-escape.xpi

REM Clean up
rmdir /s /q temp_package

echo.
echo Package created: tab-close-on-escape.xpi
echo.
echo You can now install this extension in Firefox by going to:
echo about:addons -^> Settings (gear icon) -^> Install Add-on From File...
echo.
pause
