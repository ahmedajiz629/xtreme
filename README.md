# Competitive Programming Workspace

A workspace for C++ competitive programming solutions with streamlined utilities.

## Quick Start

### Create a new problem solution
```bash
utils/create_project.bat problem-name
cd problem-name
./build.bat
```

### Test existing solution
```bash
cd existing-project
./build.bat
```

## Structure

```
xtreme/
├── utils/              # Shared utilities
│   ├── build_and_run.bat     # Universal build/test script
│   ├── create_project.bat    # Project generator
│   └── README.md
├── hello-cpp/          # Example project
├── problem-1/          # Your solutions...
├── problem-2/
└── .gitignore          # Ignores build outputs
```

## Features

- ✅ **Quick project creation** - `utils/create_project.bat name`
- ✅ **Universal build script** - Works with any Visual Studio installation
- ✅ **Auto gitignore** - Build outputs are ignored automatically  
- ✅ **VS Code integration** - Tasks and IntelliSense ready
- ✅ **Reusable utilities** - Share build logic across all projects

## Utilities

### `utils/create_project.bat`
Creates a new C++ project with template files and build scripts.

### `utils/build_and_run.bat`
Universal script that:
- Auto-detects Visual Studio 2019/2022
- Compiles C++ with MSVC
- Runs with input/output redirection
- Shows results

## VS Code Integration

Each project supports:
- **Build task**: `Ctrl+Shift+P` → "Tasks: Run Task" → "Build with MSVC"
- **Quick test**: `Ctrl+Shift+P` → "Tasks: Run Task" → "Quick Test"
- **IntelliSense**: Full C++ support with MSVC

## Example Workflow

```bash
# Create new solution
utils/create_project.bat leetcode-1234

# Edit the solution
cd leetcode-1234
# Edit main.cpp and input.txt

# Test
./build.bat

# Results in output.txt (gitignored)
```

Happy coding! 🚀