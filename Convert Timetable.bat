@echo off
setlocal EnableExtensions
chcp 65001 >nul

set "CLI=%~dp0timetable-converter\build\install\timetable-converter\bin\timetable-converter.bat"

if not exist "%CLI%" (
    echo [ERROR] Converter CLI not found at:
    echo   %CLI%
    echo Build it first with: cd /d "%~dp0timetable-converter" ^&^& gradlew.bat installDist
    pause
    exit /b 1
)

if not "%~1"=="" (
    call "%CLI%" %*
    exit /b %ERRORLEVEL%
)

set "TEMP_LIST=%TEMP%\timetable_pick_%RANDOM%_%RANDOM%.txt"
powershell -NoProfile -Sta -Command ^
    "Add-Type -AssemblyName System.Windows.Forms; " ^
    "$dlg = New-Object System.Windows.Forms.OpenFileDialog; " ^
    "$dlg.Title = 'Select Timetable File(s) to Convert to JSON'; " ^
    "$dlg.Filter = 'Timetable Files (*.pdf;*.xlsx;*.docx)|*.pdf;*.xlsx;*.docx|All Files (*.*)|*.*'; " ^
    "$dlg.Multiselect = $true; " ^
    "$dlg.InitialDirectory = '%~dp0'.TrimEnd('\'); " ^
    "if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { " ^
    "  [System.IO.File]::WriteAllLines('%TEMP_LIST%', $dlg.FileNames, (New-Object System.Text.UTF8Encoding($false))) " ^
    "}"

if not exist "%TEMP_LIST%" (
    echo Cancelled.
    exit /b 0
)

set "EXIT_CODE=0"
for /f "usebackq delims=" %%F in ("%TEMP_LIST%") do (
    if not "%%~F"=="" (
        call "%CLI%" "%%~F"
        if errorlevel 1 set "EXIT_CODE=1"
    )
)

del /q "%TEMP_LIST%" 2>nul
echo.
pause
exit /b %EXIT_CODE%
