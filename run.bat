@echo off
setlocal enabledelayedexpansion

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

echo Running project: %PROJECT_DIR%
echo.

pushd "%PROJECT_DIR%"

REM Find and test all input/output pairs
set TEST_COUNT=0
set PASSED_COUNT=0
set FAILED_COUNT=0

REM Check for numbered input/output pairs
for %%i in (1 2 3 4 5 6 7 8 9 10) do (
    if exist "input%%i.txt" if exist "output%%i.txt" (
        set /a TEST_COUNT+=1
        echo Test %%i: input%%i.txt
        main.exe < input%%i.txt > actual_output.txt 2>nul
        fc /b actual_output.txt output%%i.txt >nul 2>&1
        if !errorlevel! equ 0 (
            echo [PASS] Output matches expected
            set /a PASSED_COUNT+=1
        ) else (
            echo [FAIL] Output differs from expected
            echo Expected:
            type output%%i.txt 2>nul
            echo Actual:
            type actual_output.txt 2>nul
            echo.
            set /a FAILED_COUNT+=1
        )
        del actual_output.txt 2>nul
    )
)

if %TEST_COUNT% equ 0 (
    echo No test cases found! Expected input.txt/output.txt or input1.txt/output1.txt pairs.
    goto :end
)

echo.
echo ========================
echo Test Results Summary:
echo Total tests: %TEST_COUNT%
echo Passed: %PASSED_COUNT%
echo Failed: %FAILED_COUNT%
if %FAILED_COUNT% equ 0 (
    echo [ALL TESTS PASSED] ✓
) else (
    echo [SOME TESTS FAILED] ✗
)

:end
popd
echo.
echo Finished running %PROJECT_DIR%