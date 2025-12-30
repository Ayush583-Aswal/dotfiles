# Ansible Dotfiles Setup

Automated setup script for configuring dotfiles across multiple operating systems.

## Supported Operating Systems

- **Ubuntu/Debian**
- **RedHat/CentOS/Fedora**
- **Arch Linux/Manjaro**
- **macOS**

## What Gets Installed

### Development Tools
- **GCC/G++** - C/C++ compiler
- **Python3** - Python interpreter and pip
- **Java (JDK)** - Java Development Kit
- **Node.js & NPM** - JavaScript runtime and package manager

### Command Line Tools
- **Git** - Version control
- **Neovim** - Modern text editor
- **Tmux** - Terminal multiplexer
- **FZF** - Fuzzy finder
- **Stow** - Symlink manager
- **Htop** - Process viewer
- **Ripgrep** - Fast grep alternative
- **fd-find** - Fast find alternative
- **curl/wget** - Download tools
- **xclip** - Clipboard utility (Linux only)

### Configurations
- Neovim with vim-plug and plugins
- Tmux with TPM and custom theme
- Tmux-sessionizer script with Ctrl+f keybinding
- Bashrc modifications for PATH and keybindings

## Quick Start

### One-Command Setup

```bash
cd ~/.dotfiles/bash
chmod +x setup.sh
./setup.sh
```

The script will:
1. Detect your operating system
2. Install Ansible if not present
3. Run the playbook to install all packages
4. Configure your dotfiles
5. Set up keybindings and scripts

### Manual Setup

If you prefer to run the Ansible playbook manually:

```bash
# Install Ansible first (if not installed)
# Ubuntu/Debian
sudo apt update && sudo apt install -y ansible

# RedHat/Fedora
sudo dnf install -y ansible

# Arch Linux
sudo pacman -Sy ansible

# macOS
brew install ansible

# Run the playbook
cd ~/.dotfiles/bash
ansible-playbook setup.yml --ask-become-pass
```

## What the Playbook Does

1. **Detects OS** - Automatically identifies your operating system
2. **Installs Packages** - Installs all development tools and utilities
3. **Clones Dotfiles** - Gets your dotfiles from GitHub (if not present)
4. **Installs Plugin Managers**:
   - vim-plug for Neovim
   - TPM for Tmux
5. **Creates Symlinks** - Uses GNU Stow to link configurations
6. **Makes Scripts Executable** - Sets proper permissions on tmux-sessionizer
7. **Configures Bashrc** - Adds PATH and keybinding for tmux-sessionizer

## Post-Installation

After running the setup script:

```bash
# Apply bashrc changes
source ~/.bashrc

# Install Neovim plugins
nvim
:PlugInstall
:q

# Install Tmux plugins
tmux
# Press: Ctrl+b then I (capital i)

# Test tmux-sessionizer
# Press: Ctrl+f
```

## Configuration Files

- `setup.yml` - Main Ansible playbook
- `ansible.cfg` - Ansible configuration
- `inventory` - Hosts inventory (localhost)
- `setup.sh` - Wrapper script for easy execution

## Customization

### Adding More Packages

Edit `setup.yml` and add packages to the respective OS sections:

```yaml
- name: Set package manager for Debian/Ubuntu
  set_fact:
    packages:
      - git
      - neovim
      - your-package-here  # Add here
```

### Changing Keybindings

Modify the bashrc configuration tasks in `setup.yml`:

```yaml
- name: Add custom keybinding to bashrc
  lineinfile:
    path: "{{ user_home }}/.bashrc"
    line: 'bind -x '\''"\\C-f": your-command'\'''
```

## Troubleshooting

### Ansible Not Found
Run the `setup.sh` script which will install Ansible automatically.

### Permission Denied
Make sure to run with `--ask-become-pass` to provide sudo password when needed.

### Package Installation Fails
- Check your internet connection
- Verify package names for your specific OS distribution
- Update package cache manually: `sudo apt update` or equivalent

### Stow Conflicts
If stow reports conflicts, backup existing config files:
```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.tmux.conf ~/.tmux.conf.backup
```

Then re-run the playbook.

## Idempotency

The playbook is idempotent - you can run it multiple times safely. It will:
- Skip already installed packages
- Not duplicate bashrc entries
- Not re-clone existing repositories
- Update configurations to latest version

## Running on Fresh System

```bash
# 1. Install git (if not present)
sudo apt install git  # Ubuntu/Debian
sudo dnf install git  # RedHat/Fedora
sudo pacman -S git    # Arch
brew install git      # macOS

# 2. Clone dotfiles
git clone https://github.com/Ayush583-Aswal/dotfiles.git ~/.dotfiles

# 3. Run setup
cd ~/.dotfiles/bash
chmod +x setup.sh
./setup.sh

# 4. Apply changes
source ~/.bashrc
```

## Notes

- For macOS, Homebrew will be installed automatically if not present
- The playbook preserves existing configurations
- All operations are logged to stdout
- Root/sudo access is required for package installation
