@echo off
rem Build VisualCompare for Far 3 x64 with Free Pascal 3.2.2 (no Delphi, no other tools needed).
rem usage: build.cmd [output folder]   (default Bin3x64\VisComp, relative to this folder)
rem Needs FPC 3.2.2 for Windows with the x86_64-win64 cross compiler, for example
rem winget install FreePascal.FreePascalCompiler (installs to C:\FPC\3.2.2).
rem Set FPCDIR if Free Pascal is somewhere else.
setlocal
cd /d "%~dp0"
if not defined FPCDIR set "FPCDIR=C:\FPC\3.2.2"
set "FPCBIN=%FPCDIR%\bin\i386-win32"
if not exist "%FPCBIN%\ppcrossx64.exe" (
  echo build.cmd: %FPCBIN%\ppcrossx64.exe not found; install Free Pascal 3.2.2 or set FPCDIR 1>&2
  exit /b 1
)
rem windres preprocesses with FPC's own gcc -E, which finds cpp.exe on PATH: FPC's goes first.
set "PATH=%FPCBIN%;%PATH%"
set "OUT=%~1"
if not defined OUT set "OUT=Bin3x64\VisComp"
if not exist "%OUT%\units" md "%OUT%\units" || exit /b 1

"%FPCBIN%\windres.exe" -D Far3 -D x64 -i VisCompW.rc -O res -o VisCompW.res || exit /b 1
"%FPCBIN%\ppcrossx64.exe" -n @lib\MixLib\fpc.cfg -Twin64 -dFar3 ^
  -Filib\MixLib -Fulib\FarAPI -Fulib\FarLib ^
  -Fulib\MixLib -Fulib\MixLib\Win -Fulib\MixLib\FPC ^
  "-Fu%FPCDIR%\units\x86_64-win64\*" "-FU%OUT%\units" "-FE%OUT%" VisComp.dpr || exit /b 1

for %%f in (Doc\*.lng Doc\*.hlf Doc\History.txt Doc\file_id.diz) do copy /y "%%f" "%OUT%\" >nul || exit /b 1
echo built %OUT%\VisComp.dll
