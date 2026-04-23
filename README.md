# DeepTutor Environment Setup

This repository contains setup instructions and automation scripts for the DeepTutor environment.

## Quick Start

### Option 1: Automated Setup (Recommended)

Run the provided setup script to automatically clone DeepTutor and set up the environment:

```bash
bash scripts/setup.sh
```

### Option 2: Manual Setup

Follow the steps below to manually set up the DeepTutor environment.

#### 1. Clone the DeepTutor Repository

```bash
git clone https://github.com/HKUDS/DeepTutor.git
cd DeepTutor
```

#### 2. Create and Activate a Python Virtual Environment

Choose one of the following based on your setup:

**Using Anaconda/Miniconda:**
```bash
conda create -n deeptutor python=3.11
conda activate deeptutor
```

**Using venv on macOS/Linux:**
```bash
python -m venv .venv
source .venv/bin/activate
```

**Using venv on Windows:**
```bash
python -m venv .venv
.venv\Scripts\activate
```

#### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

#### 4. Launch the Guided Tour

```bash
python scripts/start_tour.py
```

## Requirements

- Python 3.11 or higher
- pip (Python package manager) or conda
- Git

## Troubleshooting

### Virtual Environment Issues

If you encounter issues with the virtual environment:

1. **Clear previous environments:**
   ```bash
   # For conda
   conda env remove -n deeptutor
   
   # For venv
   rm -rf .venv
   ```

2. **Recreate the environment** following the steps above.

### Installation Issues

If dependencies fail to install:

1. Ensure Python 3.11 is installed: `python --version`
2. Upgrade pip: `pip install --upgrade pip`
3. Install dependencies with verbose output: `pip install -r requirements.txt -v`

## Project Structure

```
.
├── README.md              # This file
├── scripts/
│   ├── setup.sh          # Automated setup script
│   └── start_tour.py     # Launch the guided tour (from DeepTutor)
└── DeepTutor/            # DeepTutor repository (after setup)
```

## Additional Resources

- **DeepTutor GitHub:** https://github.com/HKUDS/DeepTutor
- **Python Virtual Environments:** https://docs.python.org/3/tutorial/venv.html
- **Conda Documentation:** https://conda.io/projects/conda/en/latest/user-guide/tasks/manage-environments.html

## Next Steps

After setup, you can:

1. Explore DeepTutor's guided tour: `python scripts/start_tour.py`
2. Review DeepTutor's documentation in the cloned repository
3. Start working with DeepTutor's features and APIs

---

For more information, visit the [DeepTutor repository](https://github.com/HKUDS/DeepTutor).
