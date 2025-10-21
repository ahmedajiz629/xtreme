@echo off
setlocal

if "%~1"=="" (
    echo Usage: %0 ^<project_directory^>
    echo Example: %0 hello-cpp
    echo Example: %0 test-clean
    exit /b 1
)

set PROJECT_DIR=%~1

REM Check if project directory exists
if not exist "%PROJECT_DIR%" (
    echo Error: Directory '%PROJECT_DIR%' not found!
    exit /b 1
)

REM Check if main.cpp exists in the project directory
if not exist "%PROJECT_DIR%\main.cpp" (
    echo Error: main.cpp not found in '%PROJECT_DIR%'!
    exit /b 1
)

REM Check if input.txt exists in the project directory
if not exist "%PROJECT_DIR%\input.txt" (
    echo Error: input.txt not found in '%PROJECT_DIR%'!
    exit /b 1
)

echo Running project: %PROJECT_DIR%
echo.

REM Change to project directory and run the build utility
pushd "%PROJECT_DIR%"
call "%~dp0utils\build_and_run.bat" main.cpp input.txt
popd

echo.
echo Finished running %PROJECT_DIR%