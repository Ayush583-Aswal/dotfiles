# Dotfiles

My personal configuration files for setting up a new development environment.

## Contents

- **nvim**: Neovim configuration with vim-plug and fzf integration
- **tmux**: Tmux configuration with custom theme and keybindings
- **scripts**: Custom utility scripts including tmux-sessionizer
- **bash**: Ansible automation scripts for cross-platform setup

## Quick Setup (Recommended)

### Automated Setup with Ansible

For a fully automated setup on a fresh system:

```bash
# Clone the repository
git clone https://github.com/Ayush583-Aswal/dotfiles.git ~/.dotfiles

# Run the automated setup script
cd ~/.dotfiles/bash
chmod +x setup.sh
./setup.sh

# Apply changes
source ~/.bashrc
```

This will automatically:
- Detect your OS (Ubuntu, RedHat, Arch, macOS)
- Install Ansible if needed
- Install all required packages (gcc, python3, java, npm, htop, fzf, etc.)
- Configure Neovim, Tmux, and scripts
- Set up keybindings and PATH

For more details, see [bash/README.md](bash/README.md)

## Manual Setup Instructions

If you prefer manual installation or want to understand each step:

### 1. Clone the Repository

```bash
cd ~
git clone https://github.com/Ayush583-Aswal/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Install Prerequisites

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install -y git neovim tmux fzf stow xclip curl gcc python3 python3-pip default-jdk nodejs npm htop

# RedHat/Fedora
sudo dnf install -y git neovim tmux fzf stow xclip curl gcc python3 python3-pip java-latest-openjdk nodejs npm htop

# Arch Linux
sudo pacman -Sy git neovim tmux fzf stow xclip curl gcc python python-pip jdk-openjdk nodejs npm htop

# macOS
brew install git neovim tmux fzf stow curl gcc python3 openjdk node htop
```

### 3. Install Neovim Plugin Manager (vim-plug)

```bash
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

### 4. Install Tmux Plugin Manager (TPM)

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

### 5. Create Symbolic Links Using GNU Stow

From the `~/.dotfiles` directory, create symlinks for each configuration:

```bash
# Symlink Neovim config
stow nvim

# Symlink Tmux config
stow tmux

# Symlink scripts
stow scripts
```

**Alternative Manual Method** (if you prefer not to use stow):

```bash
# Neovim
ln -sf ~/.dotfiles/nvim/.config/nvim ~/.config/nvim

# Tmux
ln -sf ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf

# Scripts
mkdir -p ~/.local/bin
ln -sf ~/.dotfiles/scripts/.local/bin/tmux-sessionizer ~/.local/bin/tmux-sessionizer
chmod +x ~/.local/bin/tmux-sessionizer
```

### 6. Configure Bashrc

Add the following lines to your `~/.bashrc`:

```bash
# Add local bin to PATH
export PATH="$HOME/.local/bin:$PATH"

# Bind Ctrl+f to tmux-sessionizer
bind -x '"\C-f": tmux-sessionizer'
```

You can add them manually or run this command:

```bash
cat >> ~/.bashrc << 'EOF'

# Dotfiles configuration
export PATH="$HOME/.local/bin:$PATH"
bind -x '"\C-f": tmux-sessionizer'
EOF
```

Then source the bashrc:

```bash
source ~/.bashrc
```

### 7. Install Neovim Plugins

Open Neovim and install plugins:

```bash
nvim
```

Inside Neovim, run:
```vim
:PlugInstall
```

Then quit and reopen Neovim:
```vim
:q
```

### 8. Install Tmux Plugins

Start tmux:
```bash
tmux
```

Press `Ctrl+b` then `I` (capital i) to install tmux plugins.

## Features

### Neovim Configuration

- **Line numbers**: Absolute and relative line numbers enabled
- **FZF integration**: Fuzzy file finding with `Ctrl+p` and `<leader>pf`
- **Smart indentation**: 4-space tabs with smart indenting
- **Custom keybindings**:
  - `<Space>` as leader key
  - `<leader>pv`: Open file explorer
  - `<leader><CR>`: Reload config
  - `<leader>p`: Paste without yanking
  - `<leader>y`: Yank to system clipboard
  - `J/K` in visual mode: Move lines up/down

### Tmux Configuration

- **Mouse support**: Enabled for easy pane resizing and scrolling
- **Vi mode**: Vi-style copy mode keybindings
- **Custom theme**: Nord-inspired color scheme
- **Keybindings**:
  - Prefix: `Ctrl+b`
  - `r`: Reload tmux config
  - Vi-style copy mode (`v` to select, `y` to copy)
- **Plugins**:
  - tmux-sensible: Sensible defaults
  - tmux-yank: Enhanced clipboard integration
  - vim-tmux-navigator: Seamless vim/tmux navigation

### Tmux Sessionizer Script

A fuzzy finder for quickly switching between tmux sessions based on directories.

- **Usage**: Press `Ctrl+f` in bash to launch the sessionizer
- **Searches**: Home directory and `~/vs` directory (add the list of directories that you want)
- **Auto-creates**: New tmux sessions for selected directories
- **Smart switching**: Switches or attaches based on current context

## Updating Configurations

To update your dotfiles:

```bash
cd ~/.dotfiles
git pull origin main
```

If you're using stow, re-stow to update symlinks:
```bash
stow -R nvim tmux scripts
```

## Troubleshooting

### Tmux plugins not loading
- Make sure TPM is installed: `ls ~/.tmux/plugins/tpm`
- Press `Ctrl+b` + `I` to install plugins

### Neovim plugins not working
- Run `:PlugInstall` inside Neovim
- Ensure curl is installed for vim-plug

### tmux-sessionizer not found
- Verify the script is executable: `chmod +x ~/.local/bin/tmux-sessionizer`
- Check PATH includes `~/.local/bin`: `echo $PATH`
- Source bashrc: `source ~/.bashrc`

### Ctrl+f keybinding not working
- Make sure the bashrc lines are added and sourced
- Restart your terminal or run `source ~/.bashrc`

## License

Feel free to use and modify these configurations for your own setup.
