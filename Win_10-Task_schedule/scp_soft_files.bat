@echo off
REM ============================================================
REM  scp_soft_files.bat
REM  Uploads TODAY's soft-031* files from Z:\upload_logs
REM  to the Linux server using SCP with an SSH key (no password).
REM ============================================================

set "SRC_DIR=Z:\upload_logs"
set "FILE_PATTERN=soft-031*"

set "REMOTE_HOST=10.32.190.29"
set "REMOTE_USER=root"
set "REMOTE_DIR=/usr2/edmssoftfiles"
set "KEY=%USERPROFILE%\.ssh\id_edms"

set "STAGE=%TEMP%\soft_stage"
set "LOG=C:\Scripts\scp_soft_files.log"
set "ROBO=%SystemRoot%\System32\robocopy.exe"
set "SCP=%SystemRoot%\System32\OpenSSH\scp.exe"
set /a COUNT=0
set /a FAILED=0

if not exist "C:\Scripts" mkdir "C:\Scripts"

echo ==== SCP run started: %date% %time% ==== >> "%LOG%"

if not exist "%SCP%" goto NOSCP
if not exist "%KEY%" goto NOKEY
if not exist "%SRC_DIR%\." goto NOSRC

REM ---- Today's date as YYYYMMDD ----
for /f "tokens=2 delims==" %%i in ('wmic os get localdatetime /value') do set "DT=%%i"
set "TODAY=%DT:~0,8%"
echo Today = %TODAY% >> "%LOG%"

REM ---- Put only today's files in a fresh temporary folder ----
if exist "%STAGE%" rmdir /s /q "%STAGE%"
mkdir "%STAGE%"
"%ROBO%" "%SRC_DIR%\." "%STAGE%\." %FILE_PATTERN% /MAXAGE:%TODAY% /R:2 /W:5 /NP /LOG+:"%LOG%"
if errorlevel 8 goto FAIL_COPY

REM ---- Upload each staged file ----
pushd "%STAGE%"
for %%F in (*) do call :SEND "%%~nxF"
popd

if %COUNT%==0 goto NOFILES
if %FAILED% GTR 0 goto FAIL
goto DONE

:SEND
set /a COUNT+=1
echo Uploading %~1 ... >> "%LOG%"
"%SCP%" -i "%KEY%" -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o ConnectTimeout=30 "%~1" %REMOTE_USER%@%REMOTE_HOST%:%REMOTE_DIR%/ 2>> "%LOG%"
if errorlevel 1 (
    echo   FAILED: %~1 ^(scp exit code %ERRORLEVEL%^) >> "%LOG%"
    set /a FAILED+=1
) else (
    echo   OK: %~1 >> "%LOG%"
)
goto :EOF

:NOSCP
echo ERROR: scp.exe not found. Install "OpenSSH Client" in Windows Optional Features >> "%LOG%"
exit /b 1

:NOKEY
echo ERROR: SSH key not found at %KEY% >> "%LOG%"
exit /b 1

:NOSRC
echo ERROR: Source folder %SRC_DIR% not found >> "%LOG%"
exit /b 1

:NOFILES
echo No %FILE_PATTERN% file dated today found in %SRC_DIR% >> "%LOG%"
if exist "%STAGE%" rmdir /s /q "%STAGE%"
echo ==== SCP run finished: %date% %time% ==== >> "%LOG%"
exit /b 0

:FAIL_COPY
echo ERROR: could not stage today's files ^(robocopy failed^) >> "%LOG%"
exit /b 1

:FAIL
echo ERROR: %FAILED% of %COUNT% file^(s^) failed to upload >> "%LOG%"
if exist "%STAGE%" rmdir /s /q "%STAGE%"
exit /b 1

:DONE
if exist "%STAGE%" rmdir /s /q "%STAGE%"
echo ==== SCP run finished: %date% %time% ^(%COUNT% file^(s^) uploaded^) ==== >> "%LOG%"
exit /b 0
