#!/usr/bin/env python3
"""
DeepTutor Environment Setup Script

This script automates the setup of the DeepTutor environment across platforms.
"""

import os
import sys
import subprocess
import platform
from pathlib import Path


def run_command(cmd, description=None):
    """Run a command and handle errors."""
    if description:
        print(f"\n{description}...")
    try:
        result = subprocess.run(cmd, shell=True, check=True, capture_output=False)
        return result.returncode == 0
    except subprocess.CalledProcessError as e:
        print(f"❌ Error: Command failed with exit code {e.returncode}")
        return False


def check_python_version():
    """Check if Python 3.11+ is available."""
    print("Checking Python version...")
    version = f"{sys.version_info.major}.{sys.version_info.minor}"
    print(f"✓ Found Python {version}")

    if sys.version_info < (3, 11):
        print(f"⚠ Warning: Python 3.11+ is recommended. Current version: {version}")


def check_git():
    """Check if Git is available."""
    try:
        subprocess.run(["git", "--version"], capture_output=True, check=True)
        return True
    except (FileNotFoundError, subprocess.CalledProcessError):
        return False


def clone_deeptutor():
    """Clone the DeepTutor repository."""
    if Path("DeepTutor").exists():
        print("✓ DeepTutor directory already exists, skipping clone")
        return True

    print("\nCloning DeepTutor repository...")
    if not check_git():
        print("❌ Error: Git is not installed. Please install Git.")
        return False

    return run_command(
        "git clone https://github.com/HKUDS/DeepTutor.git",
        "Cloning repository"
    )


def create_virtual_environment():
    """Create a virtual environment."""
    os.chdir("DeepTutor")

    # Check for conda
    conda_available = False
    try:
        subprocess.run(["conda", "--version"], capture_output=True, check=True)
        conda_available = True
    except (FileNotFoundError, subprocess.CalledProcessError):
        pass

    print("\nCreating virtual environment...")

    if conda_available:
        print("Detected conda. Creating environment with conda...")
        return run_command("conda create -n deeptutor python=3.11 -y")
    else:
        print("Creating virtual environment with venv...")
        return run_command(f"{sys.executable} -m venv .venv")


def print_activation_instructions():
    """Print instructions for activating the virtual environment."""
    system = platform.system()

    print("\n✓ Virtual environment created")
    print("\nTo activate the environment:")

    if system == "Windows":
        print("  .venv\\Scripts\\activate")
    else:
        print("  source .venv/bin/activate")


def print_next_steps():
    """Print next steps for the user."""
    print("\n" + "=" * 42)
    print("✓ Setup complete!")
    print("=" * 42)
    print("\nNext steps:")
    print("1. Activate the virtual environment (see above)")
    print("2. Install dependencies: pip install -r requirements.txt")
    print("3. Launch the guided tour: python scripts/start_tour.py")
    print()


def main():
    """Main setup function."""
    print("=" * 42)
    print("DeepTutor Environment Setup")
    print("=" * 42)

    # Check Python version
    check_python_version()

    # Clone DeepTutor
    if not clone_deeptutor():
        print("❌ Failed to clone DeepTutor repository")
        return 1

    # Create virtual environment
    if not create_virtual_environment():
        print("❌ Failed to create virtual environment")
        return 1

    print_activation_instructions()
    print_next_steps()

    return 0


if __name__ == "__main__":
    sys.exit(main())
