#!/usr/bin/env bash

# Dotfiles Setup Script
# This script installs Ansible and runs the playbook to setup the environment

set -e

echo "=================================="
echo "Dotfiles Automated Setup"
echo "=================================="
echo ""

# Detect OS
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        OS=$ID
        echo "Detected OS: $OS"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    echo "Detected OS: macOS"
else
    echo "Unsupported OS: $OSTYPE"
    exit 1
fi

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Install Ansible if not present
if ! command_exists ansible; then
    echo ""
    echo "Ansible not found. Installing Ansible..."
    
    case $OS in
        ubuntu|debian)
            sudo apt update
            sudo apt install -y software-properties-common
            sudo apt-add-repository --yes --update ppa:ansible/ansible 2>/dev/null || true
            sudo apt install -y ansible
            ;;
        fedora|rhel|centos)
            sudo dnf install -y ansible
            ;;
        arch|manjaro)
            sudo pacman -Sy --noconfirm ansible
            ;;
        macos)
            if ! command_exists brew; then
                echo "Installing Homebrew..."
                /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
            fi
            brew install ansible
            ;;
        *)
            echo "Please install Ansible manually for your OS"
            exit 1
            ;;
    esac
    
    echo "Ansible installed successfully!"
else
    echo "Ansible is already installed: $(ansible --version | head -n1)"
fi

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Run the Ansible playbook
echo ""
echo "Running Ansible playbook..."
echo ""

cd "$SCRIPT_DIR"

# Check if running with sudo for Linux systems
if [[ "$OS" != "macos" ]]; then
    if [ "$EUID" -ne 0 ]; then
        echo "Running playbook with sudo (password may be required)..."
        ansible-playbook setup.yml --ask-become-pass
    else
        ansible-playbook setup.yml
    fi
else
    # macOS doesn't need sudo for most operations
    ansible-playbook setup.yml
fi

echo ""
echo "=================================="
echo "Setup completed successfully!"
echo "=================================="
echo ""
echo "Please run the following command to apply changes:"
echo "  source ~/.bashrc"
echo ""
echo "Then:"
echo "  1. Open Neovim and run :PlugInstall"
echo "  2. Start tmux and press Ctrl+b then I (capital i)"
echo "  3. Press Ctrl+f to test tmux-sessionizer"
echo ""
