@echo off
REM ============================================================
REM  copy_zip.bat
REM  Copies TODAY's .zip files from SRC to DST
REM  (works with mapped network drives)
REM ============================================================

REM NOTE: no trailing backslash at the end of these paths (robocopy quirk)
set "SRC=Y:\DVDUploadAutomationUtillity\CDROMPath"
set "DST=Z:"

set "LOG=C:\Scripts\copy_zip.log"
set "ROBO=%SystemRoot%\System32\robocopy.exe"

if not exist "C:\Scripts" mkdir "C:\Scripts"

echo ==== Run started: %date% %time% ==== >> "%LOG%"

if not exist "%SRC%\." goto NOSRC
if not exist "%DST%\." goto NODST
if not exist "%ROBO%" goto NOROBO

REM ---- Today's date as YYYYMMDD (independent of regional settings) ----
for /f "tokens=2 delims==" %%i in ('wmic os get localdatetime /value') do set "DT=%%i"
set "TODAY=%DT:~0,8%"
echo Today = %TODAY% >> "%LOG%"

REM ---- Copy today's zip files ----
echo --- Copying today's ZIP files --- >> "%LOG%"
"%ROBO%" "%SRC%\." "%DST%\." *.zip /MAXAGE:%TODAY% /XO /R:2 /W:5 /NP /LOG+:"%LOG%"
set "RC=%ERRORLEVEL%"
REM Robocopy exit codes below 8 mean success
if %RC% GEQ 8 goto FAIL

goto DONE

:NOSRC
echo ERROR: Source folder %SRC% not found >> "%LOG%"
exit /b 1

:NODST
echo ERROR: Destination drive %DST% not found >> "%LOG%"
exit /b 1

:NOROBO
echo ERROR: robocopy.exe not found >> "%LOG%"
exit /b 1

:FAIL
echo ERROR: copy failed with code %RC% >> "%LOG%"
exit /b %RC%

:DONE
echo ==== Run finished: %date% %time% ==== >> "%LOG%"
exit /b 0
