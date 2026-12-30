@echo off
setlocal EnableExtensions
chcp 65001 >nul

set "CLI=%~dp0timetable-converter\build\install\timetable-converter\bin\timetable-converter.bat"
set "PORTABLE_EXE=%~dp0TimetableConverter\TimetableConverter.exe"
set "LIB_DIR=%~dp0lib"
set "MAIN_CLASS=town.amrita.timetable.cli.TimetableConverterCliKt"
set "MODE="

if exist "%CLI%" (
    set "MODE=CLI"
) else if exist "%PORTABLE_EXE%" (
    set "MODE=EXE"
) else if exist "%LIB_DIR%\timetable-converter-1.0.0.jar" (
    where java >nul 2>&1
    if not errorlevel 1 set "MODE=JAVA"
)

if "%MODE%"=="" (
    echo [ERROR] Converter not found.
    echo Extract TimetableConverter-Portable.zip here, or install Java 17+ to use lib\.
    pause
    exit /b 1
)

if not "%~1"=="" (
    call :run_target %*
    exit /b %ERRORLEVEL%
)

set "TEMP_LIST=%TEMP%\timetable_pick_%RANDOM%_%RANDOM%.txt"
powershell -NoProfile -Sta -Command ^
    "Add-Type -AssemblyName System.Windows.Forms; " ^
    "$dlg = New-Object System.Windows.Forms.OpenFileDialog; " ^
    "$dlg.Title = 'Select Timetable File(s) to Convert to JSON'; " ^
    "$dlg.Filter = 'Timetable Files (*.pdf)|*.pdf|All Files (*.*)|*.*'; " ^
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
        call :run_target "%%~F"
        if errorlevel 1 set "EXIT_CODE=1"
    )
)

del /q "%TEMP_LIST%" 2>nul
echo.
pause
exit /b %EXIT_CODE%

:run_target
if "%MODE%"=="CLI" (
    call "%CLI%" %*
    exit /b %ERRORLEVEL%
)
if "%MODE%"=="EXE" (
    "%PORTABLE_EXE%" %*
    exit /b %ERRORLEVEL%
)
java -cp "%LIB_DIR%\*" "%MAIN_CLASS%" %*
exit /b %ERRORLEVEL%
