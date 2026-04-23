# DeepTutor Setup Project

## Overview

This project provides setup instructions and automation scripts for configuring the DeepTutor environment. It includes:

- **README.md**: Comprehensive setup guide with manual and automated options
- **scripts/setup.sh**: Bash script for Linux/macOS setup
- **scripts/setup.bat**: Batch script for Windows setup
- **scripts/setup.py**: Cross-platform Python setup script

## Quick Start

Choose one of the setup methods:

### Method 1: Bash (Linux/macOS)
```bash
bash scripts/setup.sh
```

### Method 2: Batch (Windows)
```cmd
scripts\setup.bat
```

### Method 3: Python (All Platforms)
```bash
python scripts/setup.py
```

## What the Setup Does

1. Checks for Python 3.11+
2. Clones the DeepTutor repository from GitHub
3. Creates a Python virtual environment (using conda or venv)
4. Provides next steps for installing dependencies and launching the guided tour

## File Structure

```
.
├── README.md              # Main documentation
├── CLAUDE.md             # This file
├── .gitignore            # Git ignore rules
└── scripts/
    ├── setup.sh          # Bash setup script
    ├── setup.bat         # Windows setup script
    └── setup.py          # Python setup script
```

## Development Branch

This work is on the `claude/setup-deeptutor-env-U6ORU` branch.

## Git Workflow

When making changes:
1. Edit files in the working directory
2. Test changes locally
3. Commit with descriptive messages: `git commit -m "description"`
4. Push to the branch: `git push -u origin claude/setup-deeptutor-env-U6ORU`

## Environment Variables

No special environment variables are required for basic setup. The scripts will:
- Use system Python by default
- Create a local virtual environment in the DeepTutor directory
- Use conda if available, otherwise fall back to venv

## Common Issues

### Python Version
Ensure Python 3.11+ is installed:
```bash
python --version
```

### Git Not Found
Install Git from https://git-scm.com/

### Permission Denied (Linux/macOS)
If you get a permission error on the shell scripts:
```bash
chmod +x scripts/setup.sh
```

## Next Steps After Setup

1. Navigate to the DeepTutor directory:
   ```bash
   cd DeepTutor
   ```

2. Activate the virtual environment:
   - **Conda**: `conda activate deeptutor`
   - **Venv (Linux/macOS)**: `source .venv/bin/activate`
   - **Venv (Windows)**: `.venv\Scripts\activate`

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

4. Launch the guided tour:
   ```bash
   python scripts/start_tour.py
   ```

## References

- [DeepTutor GitHub Repository](https://github.com/HKUDS/DeepTutor)
- [Python Virtual Environments](https://docs.python.org/3/tutorial/venv.html)
- [Conda Documentation](https://conda.io/)
