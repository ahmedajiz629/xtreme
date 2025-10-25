@echo off
setlocal

REM Check if a cpp file was provided as argument
if "%~1"=="" (
    echo Usage: %0 ^<cpp_file^> [input_file]
    echo Example: %0 main.cpp input.txt
    exit /b 1
)

set CPP_FILE=%~1
set INPUT_FILE=%~2

REM Default input file if not provided
if "%INPUT_FILE%"=="" set INPUT_FILE=input.txt

REM Check if cpp file exists
if not exist "%CPP_FILE%" (
    echo Error: %CPP_FILE% not found!
    exit /b 1
)

REM Check if input file exists
if not exist "%INPUT_FILE%" (
    echo Error: %INPUT_FILE% not found!
    exit /b 1
)

echo Setting up Visual Studio environment...

REM Try different Visual Studio versions and editions
if exist "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

if exist "C:\Program Files\Microsoft Visual Studio\2022\Professional\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files\Microsoft Visual Studio\2022\Professional\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

if exist "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files\Microsoft Visual Studio\2022\Enterprise\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

if exist "C:\Program Files (x86)\Microsoft Visual Studio\2019\Community\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files (x86)\Microsoft Visual Studio\2019\Community\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

if exist "C:\Program Files (x86)\Microsoft Visual Studio\2019\Professional\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files (x86)\Microsoft Visual Studio\2019\Professional\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

if exist "C:\Program Files (x86)\Microsoft Visual Studio\2019\Enterprise\VC\Auxiliary\Build\vcvars64.bat" (
    call "C:\Program Files (x86)\Microsoft Visual Studio\2019\Enterprise\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
    goto :compile
)

echo Error: Visual Studio not found in standard locations.
echo Please check your Visual Studio installation.
exit /b 1

:compile
set EXE_NAME=%~n1.exe
echo Compiling %CPP_FILE%...
cl /EHsc "%CPP_FILE%" /Fe:"%EXE_NAME%" >nul 2>&1
if %errorlevel% neq 0 (
    echo Compilation failed! Running with verbose output:
    cl /EHsc "%CPP_FILE%" /Fe:"%EXE_NAME%"
    exit /b 1
)

echo Running %EXE_NAME% with %INPUT_FILE%...
"%EXE_NAME%" < "%INPUT_FILE%" > output.txt
if %errorlevel% neq 0 (
    echo Program execution failed!
    exit /b 1
)

echo Output:
type output.txt
echo.
echo Done! Check output.txt for results.