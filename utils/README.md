# C++ Competitive Programming Utilities

This directory contains utilities for quickly creating and testing C++ solutions.

## Usage

### Create a new project
```bash
utils/create_project.bat project-name
```

### Build and run existing project
```bash
utils/build_and_run.bat main.cpp input.txt
```

## Files

### `create_project.bat`
Creates a new C++ project with:
- `main.cpp` - Template solution
- `input.txt` - Sample input
- `build.bat` - Quick build script
- `README.md` - Project documentation

### `build_and_run.bat`
Universal build and test script that:
- Automatically detects Visual Studio installation
- Compiles C++ files with MSVC
- Runs with input/output redirection
- Shows results

### `vscode_tasks_template.json`
Template for VS Code tasks configuration

## Quick Start Example

```bash
# Create new project
utils/create_project.bat hello-world

# Go to project and test
cd hello-world
./build.bat
```

## Features

- ✅ Auto-detects Visual Studio 2019/2022 (Community/Professional/Enterprise)
- ✅ Proper gitignore for build outputs
- ✅ Reusable across multiple projects
- ✅ Quick project scaffolding
- ✅ VS Code integration ready