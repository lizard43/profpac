@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "BASELINE=roms\original\profpac.zip"
set "OUTPUT=roms\profpac.zip"
set "ZMAC=%~dp0tools\zmac.exe"
set "STAGE=build\package"
set "ORIGINAL=build\original"
set "CHECK=build\package-check"

if not exist "%ZMAC%" (
    echo ERROR: Missing bundled zmac.exe
    exit /b 1
)
echo ROM build
echo     source: %~dp0src (9 program and 14 question ROMs)
echo     output: %~dp0roms
echo.
echo [1/4] Preparing clean build and ROM output
call :verify_sha1 "%BASELINE%" fc2c27f04a1a173ae79b5fb91c69ff85cc479c9c || exit /b 1
if not exist build mkdir build
if not exist roms mkdir roms
if exist "%OUTPUT%" del /q "%OUTPUT%"
for %%D in ("%STAGE%" "%ORIGINAL%" "%CHECK%") do (
    if exist "%%~D" rmdir /s /q "%%~D"
    mkdir "%%~D"
)
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Expand-Archive -LiteralPath '%BASELINE%' -DestinationPath '%ORIGINAL%' -Force"
if errorlevel 1 exit /b 1
echo [2/4] Assembling program and question ROMs
echo       zmac: %ZMAC%
"%ZMAC%" --version 2>&1 | findstr /c:"1.3" >nul && echo       Detected zmac v1.3 compatibility mode
call :roms assemble || exit /b 1
echo      images: %~dp0roms\pps* (9 ROMs), ppq* (14 ROMs)
echo    listings: %~dp0build\professor_pacman_*.lst
echo [3/4] Verifying physical ROM images
call :roms verify || exit /b 1
echo       23/23 ROMs match original bytes
echo [4/4] Creating profpac.zip
copy /y "%ORIGINAL%\pls153a_*" "%STAGE%\" >nul || exit /b 1
echo       Including 10 original PLS153A fuse maps
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; Compress-Archive -Path '%STAGE%\*' -DestinationPath '%OUTPUT%' -Force; Expand-Archive -LiteralPath '%OUTPUT%' -DestinationPath '%CHECK%' -Force; $a=@(Get-ChildItem -File '%ORIGINAL%' | Sort-Object Name); $b=@(Get-ChildItem -File '%CHECK%' | Sort-Object Name); if ($a.Count -ne 33 -or $b.Count -ne 33 -or (Compare-Object $a.Name $b.Name)) { throw 'ZIP member inventory differs' }; foreach ($f in $a) { $g=Join-Path '%CHECK%' $f.Name; if ((Get-FileHash -LiteralPath $f.FullName -Algorithm SHA1).Hash -ne (Get-FileHash -LiteralPath $g -Algorithm SHA1).Hash) { throw ('ZIP member mismatch: '+$f.Name) } }"
if errorlevel 1 exit /b 1
for %%F in ("%ORIGINAL%\*") do (
    fc /b "%%~fF" "%CHECK%\%%~nxF" >nul || exit /b 1
)
for %%F in ("%OUTPUT%") do echo    archive: %%~fF (%%~zF bytes)
echo       33/33 ZIP members match original bytes
echo.
echo Build complete.
echo   ROM files: %~dp0roms\pps1-pps9, ppq1-ppq14
echo   MAME ZIP: %~dp0%OUTPUT%
exit /b 0

:roms
call :build_rom pps1 src\pps1.asm f7a9606ce6d66c3e6d210cc25572904aeab2b6c8 %~1 || exit /b 1
call :build_rom pps2 src\pps2.asm b730b24088dcfddbe954670ff9212b7383c923f6 %~1 || exit /b 1
call :build_rom pps3 src\pps3.asm ffbb156f417d20478117b39de28a15680993b528 %~1 || exit /b 1
call :build_rom pps4 src\pps4.asm 33c797c690801afded45091d822347e1ecc72b54 %~1 || exit /b 1
call :build_rom pps5 src\pps5.asm fb4d3ba40697425d69ee19bfdcf00aea1df5fa80 %~1 || exit /b 1
call :build_rom pps6 src\pps6.asm f706cef6518b7d839377aa8a7c75fdeed4985c57 %~1 || exit /b 1
call :build_rom pps7 src\pps7.asm 201b930cca9669114ffc97978cade69587e34a0f %~1 || exit /b 1
call :build_rom pps8 src\pps8.asm 786b30cd7a7db55bdde05909d7a1a7f122b6e546 %~1 || exit /b 1
call :build_rom pps9 src\pps9.asm 8b7ed84090dbc5181deef6f55ec755c05d4c0d5e %~1 || exit /b 1
call :build_rom ppq1 src\ppq1.asm d81caaa639f63d971a0d3199b9da6359211edf3d %~1 || exit /b 1
call :build_rom ppq2 src\ppq2.asm f9455868c70f479ede0e0621f21f69da165d9b7a %~1 || exit /b 1
call :build_rom ppq3 src\ppq3.asm 24fb14c6b31b7f27e0737605cfbf963d29dd3fc5 %~1 || exit /b 1
call :build_rom ppq4 src\ppq4.asm 92d2391e4c8aef46cc8e92b8cf9a8ec9a1b5ff68 %~1 || exit /b 1
call :build_rom ppq5 src\ppq5.asm d5d6afaadb022b109c14c3911eceb0769204df6c %~1 || exit /b 1
call :build_rom ppq6 src\ppq6.asm 45b4925709da6790676319268398f6cfcf12794b %~1 || exit /b 1
call :build_rom ppq7 src\ppq7.asm f2f09fdb13920012a6a43958b640d7a06c0c8e69 %~1 || exit /b 1
call :build_rom ppq8 src\ppq8.asm e8fe02c85e90320680a14ad560204d5c235730ad %~1 || exit /b 1
call :build_rom ppq9 src\ppq9.asm 2f03f799c319309b5ebf9a5299891d1824398ba5 %~1 || exit /b 1
call :build_rom ppq10 src\ppq10.asm db991b93001d2da16b398ee8e9b01b8f0dfe5740 %~1 || exit /b 1
call :build_rom ppq11 src\ppq11.asm 7f68a8b89117b7ab8724869401a861fe7cff28d9 %~1 || exit /b 1
call :build_rom ppq12 src\ppq12.asm c7052bf9ce9d2006dda5ddc07ad164d0119b86ea %~1 || exit /b 1
call :build_rom ppq13 src\ppq13.asm d47655300c8747698a46f30deb65fe762073e869 %~1 || exit /b 1
call :build_rom ppq14 src\ppq14.asm 73d28a79b76795d3016dd608f9ab3d255f40e477 %~1 || exit /b 1
exit /b 0

:build_rom
set "ROM=%~1"
set "SOURCE=%~2"
set "HASH=%~3"
if "%~4"=="verify" goto verify_rom
if exist "roms\%ROM%" del /q "roms\%ROM%"
if exist "build\professor_pacman_%ROM%.lst" del /q "build\professor_pacman_%ROM%.lst"
"%ZMAC%" -o "roms\%ROM%" -x "build\professor_pacman_%ROM%.lst" "%SOURCE%"
if errorlevel 1 exit /b 1
if not exist "build\professor_pacman_%ROM%.lst" exit /b 1
exit /b 0

:verify_rom
call :verify_sha1 "roms\%ROM%" "%HASH%" || exit /b 1
fc /b "roms\%ROM%" "%ORIGINAL%\%ROM%" >nul || exit /b 1
set "RANGE=$4000-$7FFF"
if "%ROM%"=="pps1" set "RANGE=$0000-$1FFF"
if "%ROM%"=="pps2" set "RANGE=$2000-$3FFF"
if "%ROM%"=="pps3" set "RANGE=$8000-$9FFF"
if "%ROM%"=="pps4" set "RANGE=$A000-$BFFF"
if "%ROM%"=="pps5" set "RANGE=$4000-$5FFF"
if "%ROM%"=="pps6" set "RANGE=$6000-$7FFF"
if "%ROM%"=="pps7" set "RANGE=$8000-$9FFF"
if "%ROM%"=="pps8" set "RANGE=$A000-$BFFF"
if "%ROM%"=="pps9" set "RANGE=$C000-$DFFF"
set "LABEL=%ROM%            "
for %%F in ("roms\%ROM%") do echo   %LABEL:~0,12% CPU %RANGE%  %%~zF bytes  SHA-1 OK
copy /y "roms\%ROM%" "%STAGE%\%ROM%" >nul || exit /b 1
exit /b 0

:verify_sha1
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $hash=(Get-FileHash -LiteralPath '%~1' -Algorithm SHA1).Hash; if ($hash -ine '%~2') { throw ('SHA-1 mismatch: %~1; expected %~2; actual '+$hash) }"
exit /b %ERRORLEVEL%
