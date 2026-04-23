#!/bin/bash
# DeepTutor Environment Setup Script
# This script automates the setup of the DeepTutor environment

set -e  # Exit on error

echo "=========================================="
echo "DeepTutor Environment Setup"
echo "=========================================="
echo ""

# Check if Python 3.11 or higher is available
echo "Checking Python version..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python 3 is not installed. Please install Python 3.11 or higher."
    exit 1
fi

PYTHON_VERSION=$(python3 --version | awk '{print $2}')
echo "✓ Found Python $PYTHON_VERSION"
echo ""

# Clone DeepTutor repository if it doesn't exist
if [ ! -d "DeepTutor" ]; then
    echo "Cloning DeepTutor repository..."
    git clone https://github.com/HKUDS/DeepTutor.git
    echo "✓ DeepTutor cloned successfully"
else
    echo "✓ DeepTutor directory already exists, skipping clone"
fi
echo ""

# Navigate to DeepTutor directory
cd DeepTutor

# Check for requirements.txt
if [ ! -f "requirements.txt" ]; then
    echo "⚠ Warning: requirements.txt not found in DeepTutor directory"
fi

# Create virtual environment
echo "Creating virtual environment..."
if command -v conda &> /dev/null; then
    echo "Detected conda. Creating environment with conda..."
    conda create -n deeptutor python=3.11 -y
    echo "✓ Virtual environment created"
    echo ""
    echo "To activate the environment, run:"
    echo "  conda activate deeptutor"
else
    echo "Creating virtual environment with venv..."
    python3 -m venv .venv
    echo "✓ Virtual environment created"
    echo ""

    # Determine OS and provide activation command
    if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
        echo "To activate the environment on Windows, run:"
        echo "  .venv\\Scripts\\activate"
    else
        echo "To activate the environment on macOS/Linux, run:"
        echo "  source .venv/bin/activate"
    fi
fi
echo ""

echo "=========================================="
echo "✓ Setup complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Activate the virtual environment (see command above)"
echo "2. Install dependencies: pip install -r requirements.txt"
echo "3. Launch the guided tour: python scripts/start_tour.py"
echo ""
