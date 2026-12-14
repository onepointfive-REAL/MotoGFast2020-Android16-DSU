@echo off
echo.
echo This is a BETA BUILD of the DSU Tool. May be unstable.
echo.

if "%~2"=="" (
    echo Usage: %~nx0 ^<device_gz_path^> ^<userdata_gb^>
    echo Example: %~nx0 /storage/emulated/0/Download/system.img.gz 4
    exit /b 1
)

echo Calculating uncompressed size (this may take a minute)...
for /f "tokens=1" %%S in ('adb shell "gzip -dc \"%~1\" | wc -c"') do set "SYSTEM_BYTES=%%S"

echo %SYSTEM_BYTES%| findstr /r "^[1-9][0-9]*$" >nul || (
    echo [ERROR] Could not read valid byte size from: %~1
    exit /b 1
)

for /f "delims=" %%B in ('powershell -NoProfile -Command "[int64](%2 * 1073741824)"') do set "USERDATA_BYTES=%%B"

if "%USERDATA_BYTES%"=="" (
    echo [ERROR] Invalid gigabyte value: %2
    exit /b 1
)

:: Check free space on /data in 1K-blocks and convert to bytes
for /f "tokens=4" %%F in ('adb shell "df -k /data | tail -n 1"') do set "FREE_KB=%%F"
for /f "delims=" %%A in ('powershell -NoProfile -Command "[int64]%FREE_KB% * 1024"') do set "FREE_BYTES=%%A"

:: Calculate total required bytes + 512MB safety buffer for gsid overhead
for /f "delims=" %%T in ('powershell -NoProfile -Command "[int64]%SYSTEM_BYTES% + [int64]%USERDATA_BYTES% + 536870912"') do set "TOTAL_REQ=%%T"

:: Gigabyte calculations
for /f "delims=" %%G in ('powershell -NoProfile -Command "[Math]::Round([double]%SYSTEM_BYTES% / 1073741824, 2)"') do set "SYSTEM_GB=%%G"
for /f "delims=" %%G in ('powershell -NoProfile -Command "[Math]::Round([double]%USERDATA_BYTES% / 1073741824, 2)"') do set "USERDATA_GB=%%G"
for /f "delims=" %%G in ('powershell -NoProfile -Command "[Math]::Round([double]%TOTAL_REQ% / 1073741824, 2)"') do set "TOTAL_REQ_GB=%%G"
for /f "delims=" %%G in ('powershell -NoProfile -Command "[Math]::Round([double]%FREE_BYTES% / 1073741824, 2)"') do set "FREE_GB=%%G"

:: Needed storage calculations
for /f "delims=" %%N in ('powershell -NoProfile -Command "[Math]::Max(0, [int64]%TOTAL_REQ% - [int64]%FREE_BYTES%)"') do set "NEEDED_BYTES=%%N"
for /f "delims=" %%G in ('powershell -NoProfile -Command "[Math]::Round([double]%NEEDED_BYTES% / 1073741824, 2)"') do set "NEEDED_GB=%%G"

echo ----------------------------------------
echo System Size:     %SYSTEM_BYTES% bytes ^(%SYSTEM_GB% GB^)
echo Userdata Size:   %USERDATA_BYTES% bytes ^(%USERDATA_GB% GB^)
echo Required (+buf): %TOTAL_REQ% bytes ^(%TOTAL_REQ_GB% GB^)
echo Free on /data:   %FREE_BYTES% bytes ^(%FREE_GB% GB^)
echo Needed Storage:  %NEEDED_BYTES% bytes ^(%NEEDED_GB% GB^)
echo ----------------------------------------

:: Compare free space vs required space using PowerShell (avoids 32-bit batch math limits)
for /f "delims=" %%C in ('powershell -NoProfile -Command "if ([int64]%FREE_BYTES% -lt [int64]%TOTAL_REQ%) { 'LOW' } else { 'OK' }"') do set "SPACE_STATUS=%%C"

if "%SPACE_STATUS%"=="LOW" (
    echo [ERROR] Not enough free space on /data to safely install this DSU!
    exit /b 1
)

echo Launching DSU VerificationActivity...
adb shell am start-activity -n com.android.dynsystem/com.android.dynsystem.VerificationActivity -a android.os.image.action.START_INSTALL -d "file://%~1" --el KEY_SYSTEM_SIZE %SYSTEM_BYTES% --el KEY_USERDATA_SIZE %USERDATA_BYTES%

echo.
echo Confirm the prompt on your phone screen to start installing.
