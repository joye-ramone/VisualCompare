@Echo off
rem Delphi build of VisualCompare for Far 3 (dcc32/dcc64 and brcc32 on PATH).
rem usage: bld.bat [64] [more dcc options]
rem This replaces the shared far-plugins ..\_bld.bat it used to call. It has not been
rem run since the move; the tested build is build-x64-fpc.sh (Free Pascal).
setlocal
cd /d "%~dp0"

if /i "%1" == "64" (
  set Platform=x64
  set Compiler=dcc64.exe
  set Bin=Bin3x64
  shift
) else (
  set Platform=x32
  set Compiler=dcc32.exe
  set Bin=Bin3
)

set Dest=%Bin%\VisComp
set Units=xUnits\DCC%Platform%\VisComp
if not exist %Units% md %Units%
if not exist %Dest% md %Dest%

brcc32 -dFar3 -d%Platform% VisCompA.rc || exit /b 1
brcc32 -dFar3 -d%Platform% VisCompW.rc || exit /b 1

%Compiler% -B -N%Units% -E%Dest% -dFar3 VisComp.dpr %1 %2 %3 %4 %5 %6 %7 %8 %9 || exit /b 1

copy Doc\* %Dest% >nul
copy Doc3\* %Dest% >nul
