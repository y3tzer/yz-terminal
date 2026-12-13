#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/y3tzer/yz-terminal.git"
CYAN='\033[38;2;94;234;255m'
VIOLET='\033[38;2;192;132;252m'
GREEN='\033[38;2;110;231;183m'
YELLOW='\033[38;2;252;211;77m'
DIM='\033[2m'
BOLD='\033[1m'
RESET='\033[0m'

info()  { printf "${CYAN}${BOLD}[YZ]${RESET} %s\n" "$*"; }
ok()    { printf "${GREEN}${BOLD}[OK]${RESET} %s\n" "$*"; }
warn()  { printf "${YELLOW}${BOLD}[!]${RESET}  %s\n" "$*"; }

if [[ "${1:-}" == "--uninstall" ]]; then
    info "Removing YZ Terminal scripts & templates..."
    rm -f "$HOME/.local/bin/yzfetch" "$HOME/.local/bin/yzls" "$HOME/.local/bin/yzconfig"
    rm -rf "$HOME/.local/share/yz-terminal"
    ok "Done! Your ~/.zshrc.bak.* & ~/.config/starship.toml.bak.* backups were kept intact."
    exit 0
fi

# Support running both locally (bash install.sh) AND remotely (curl ... | bash)
SCRIPT_DIR=""
TMP_CLONE=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

cleanup() {
    [[ -n "$TMP_CLONE" && -d "$TMP_CLONE" ]] && rm -rf "$TMP_CLONE"
}
trap cleanup EXIT

install_packages() {
    info "Detecting distro package manager..."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y zsh fzf bat zoxide git curl unzip fontconfig python3 \
            zsh-autosuggestions zsh-syntax-highlighting || true
        if ! command -v eza >/dev/null 2>&1; then
            sudo apt-get install -y eza 2>/dev/null || install_eza_binary
        fi
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y zsh fzf bat zoxide git curl unzip fontconfig python3 \
            zsh-autosuggestions zsh-syntax-highlighting || true
        if ! command -v eza >/dev/null 2>&1; then
            sudo dnf install -y eza 2>/dev/null || install_eza_binary
        fi
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -Syu --noconfirm --needed zsh eza fzf bat zoxide git curl unzip fontconfig python \
            zsh-autosuggestions zsh-syntax-highlighting
    elif command -v zypper >/dev/null 2>&1; then
        sudo zypper --non-interactive install zsh eza fzf bat zoxide git curl unzip fontconfig python3 \
            zsh-autosuggestions zsh-syntax-highlighting || true
        command -v eza >/dev/null 2>&1 || install_eza_binary
    else
        warn "Unrecognized package manager. Please install manually: zsh eza fzf bat zoxide git curl unzip python3."
    fi
}

install_eza_binary() {
    local arch
    arch="$(uname -m)"
    if [[ "$arch" != "x86_64" && "$arch" != "aarch64" ]]; then
        warn "Skipping auto-install of eza binary for architecture: $arch"
        return
    fi
    info "Installing latest eza binary to ~/.local/bin..."
    mkdir -p "$HOME/.local/bin"
    local tmp
    tmp="$(mktemp -d)"
    curl -fsSL "https://github.com/eza-community/eza/releases/latest/download/eza_${arch}-unknown-linux-gnu.tar.gz" \
        -o "$tmp/eza.tar.gz"
    tar -xzf "$tmp/eza.tar.gz" -C "$tmp"
    install -m 755 "$tmp/eza" "$HOME/.local/bin/eza"
    rm -rf "$tmp"
    ok "Installed eza to ~/.local/bin/eza"
}

install_starship() {
    if command -v starship >/dev/null 2>&1; then
        ok "Starship already installed ($(starship --version | head -n1))"
        return
    fi
    info "Installing Starship prompt..."
    mkdir -p "$HOME/.local/bin"
    curl -fsSL https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
    ok "Starship installed"
}

install_nerd_font() {
    local font_dir="$HOME/.local/share/fonts/JetBrainsMonoNerdFont"
    if [[ -d "$font_dir" ]] && ls "$font_dir"/*Mono*.ttf >/dev/null 2>&1; then
        ok "JetBrainsMono Nerd Font already installed"
        return
    fi
    info "Downloading & installing JetBrainsMono Nerd Font..."
    mkdir -p "$font_dir"
    local tmp
    tmp="$(mktemp -d)"
    curl -fsSL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip" \
        -o "$tmp/JetBrainsMono.zip"
    unzip -qo "$tmp/JetBrainsMono.zip" -d "$font_dir"
    rm -rf "$tmp"
    command -v fc-cache >/dev/null 2>&1 && fc-cache -f "$font_dir"
    ok "JetBrainsMono Nerd Font installed"
}

install_zsh_plugins() {
    local plug_dir="$HOME/.local/share/zsh"
    mkdir -p "$plug_dir"

    if [[ ! -d "$plug_dir/fzf-tab" ]]; then
        info "Cloning fzf-tab..."
        git clone --depth=1 https://github.com/Aloxaf/fzf-tab.git "$plug_dir/fzf-tab"
    else
        ok "fzf-tab already installed"
    fi

    if [[ ! -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
       && ! -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
       && ! -d "$plug_dir/zsh-autosuggestions" ]]; then
        info "Cloning zsh-autosuggestions (fallback)..."
        git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$plug_dir/zsh-autosuggestions"
    fi

    if [[ ! -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
       && ! -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
       && ! -d "$plug_dir/zsh-syntax-highlighting" ]]; then
        info "Cloning zsh-syntax-highlighting (fallback)..."
        git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$plug_dir/zsh-syntax-highlighting"
    fi
}

backup_file() {
    local target="$1"
    if [[ -f "$target" ]]; then
        local ts
        ts="$(date +%Y%m%d-%H%M%S)"
        cp -a "$target" "${target}.bak.${ts}"
        info "Backed up existing file to: ${target}.bak.${ts}"
    fi
}

install_configs() {
    if [[ -z "$SCRIPT_DIR" || ! -f "$SCRIPT_DIR/config/zshrc" ]]; then
        TMP_CLONE="$(mktemp -d)"
        info "Cloning yz-terminal from GitHub..."
        git clone --depth=1 "$REPO_URL" "$TMP_CLONE"
        SCRIPT_DIR="$TMP_CLONE"
    fi

    mkdir -p "$HOME/.local/bin" "$HOME/.config/yz-terminal" "$HOME/.local/share/yz-terminal/templates"

    backup_file "$HOME/.zshrc"
    backup_file "$HOME/.config/starship.toml"

    install -m 644 "$SCRIPT_DIR/config/zshrc" "$HOME/.zshrc"
    install -m 644 "$SCRIPT_DIR/config/starship.toml" "$HOME/.config/starship.toml"
    install -m 755 "$SCRIPT_DIR/bin/yzfetch" "$HOME/.local/bin/yzfetch"
    install -m 755 "$SCRIPT_DIR/bin/yzls" "$HOME/.local/bin/yzls"
    install -m 755 "$SCRIPT_DIR/bin/yzconfig" "$HOME/.local/bin/yzconfig"
    cp -a "$SCRIPT_DIR/templates/"*.toml "$HOME/.local/share/yz-terminal/templates/"
    ok "Installed configs, prompt templates, yzfetch, yzls, and yzconfig"
}

configure_terminal_font() {
    if command -v gsettings >/dev/null 2>&1 && gsettings list-schemas 2>/dev/null | grep -q '^org\.gnome\.Ptyxis$'; then
        info "Setting JetBrainsMono Nerd Font Mono 11 in Ptyxis..."
        gsettings set org.gnome.Ptyxis use-system-font false || true
        gsettings set org.gnome.Ptyxis font-name 'JetBrainsMono Nerd Font Mono 11' || true
        ok "Ptyxis font configured"
    else
        warn "Set your terminal font to 'JetBrainsMono Nerd Font Mono' (size 11) so all icons render crisply."
    fi
}

set_default_shell() {
    local zsh_bin
    zsh_bin="$(command -v zsh || true)"
    if [[ -z "$zsh_bin" ]]; then
        warn "zsh not found in PATH"
        return
    fi
    if [[ "${SHELL:-}" != "$zsh_bin" ]]; then
        info "Setting default shell to Zsh ($zsh_bin)..."
        if chsh -s "$zsh_bin" 2>/dev/null; then
            ok "Default shell changed to Zsh"
        else
            warn "Run manually to change default shell: chsh -s \"$zsh_bin\""
        fi
    else
        ok "Default shell is already Zsh"
    fi
}

main() {
    printf "\n${VIOLET}${BOLD}=== YZ Terminal Installer (Cross-Distro Linux) ===${RESET}\n\n"
    install_packages
    install_starship
    install_nerd_font
    install_zsh_plugins
    install_configs
    configure_terminal_font
    set_default_shell

    printf "\n${GREEN}${BOLD}Done!${RESET} Open a new terminal window (or run ${CYAN}exec zsh${RESET}).\n"
    printf "${DIM}Customize everything anytime with:${RESET} ${CYAN}${BOLD}yzconfig${RESET}\n"
    printf "${DIM}Commands: ls | lsv (scroll box) | ll | la | lt | cat | z <dir> | Tab (fzf-tab) | yzstop / yzstart${RESET}\n\n"
}

main "$@"
