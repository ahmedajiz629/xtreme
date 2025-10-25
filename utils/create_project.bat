@echo off
setlocal

if "%~1"=="" (
    echo Usage: %0 ^<project_name^>
    echo Example: %0 hello-world
    exit /b 1
)

set PROJECT_NAME=%~1
set PROJECT_DIR=%PROJECT_NAME%

echo Creating C++ project: %PROJECT_NAME%

REM Create project directory
if exist "%PROJECT_DIR%" (
    echo Warning: Directory %PROJECT_DIR% already exists!
    set /p CONTINUE="Continue anyway? (y/N): "
    if /i not "%CONTINUE%"=="y" exit /b 0
) else (
    mkdir "%PROJECT_DIR%"
)

REM Create main.cpp
echo Creating main.cpp...
(
echo #include ^<iostream^>
echo using namespace std;
echo.
echo int main^(^) {
echo     int a, b;
echo     cin ^>^> a ^>^> b;
echo     cout ^<^< a + b;
echo     return 0;
echo }
) > "%PROJECT_DIR%\main.cpp"

REM Create input.txt
echo Creating input.txt...
echo 5 3 > "%PROJECT_DIR%\input.txt"

echo.
echo Project %PROJECT_NAME% created successfully!
echo.
echo To test your solution:
echo   cd %PROJECT_NAME%
echo   ..\utils\build_and_run.bat main.cpp input.txt
echo.
echo Or use VS Code task: Ctrl+Shift+P ^> "Tasks: Run Task" ^> "Build and Run C++"
echo.
echo Happy coding!