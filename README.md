<div align="center">

# YZ Terminal

**A modern, animated, cross-distro Linux terminal framework — Zsh + Starship + live animated ASCII header + responsive box `ls` + interactive `yzconfig` customizer.**

[![License: MIT](https://img.shields.io/badge/License-MIT-5eeaff.svg?style=flat-square)](LICENSE)
[![Platform: Linux](https://img.shields.io/badge/Linux-Ubuntu%20%7C%20Arch%20%7C%20Fedora%20%7C%20openSUSE-c084fc.svg?style=flat-square)](#supported-distros)
[![Shell: Zsh](https://img.shields.io/badge/Shell-Zsh%20%2B%20Starship-7da5ff.svg?style=flat-square)](#whats-included)
[![GitHub stars](https://img.shields.io/github/stars/y3tzer/yz-terminal?style=flat-square&color=f472b6)](https://github.com/y3tzer/yz-terminal/stargazers)

<br />

<img src="assets/hero-demo.gif" alt="YZ Terminal live animated header, Starship prompt, and responsive box ls" width="880" />

<br />

[Quick Install](#quick-install) · [Customize (`yzconfig`)](#interactive-customizer-yzconfig) · [Themes](#animated-themes--custom-logos) · [Prompt Styles](#shell-prompt-styles) · [Shortcuts](#commands--keybindings)

</div>

---

## Why YZ Terminal?

Most terminal setups either stay completely static or rely on slow legacy plugin managers. **YZ Terminal** combines a fast Rust/Python stack with a **live 18 FPS animated ASCII header (`yzfetch`)**, a **responsive multi-column box `ls`/`lsv` (`yzls`)**, and a **`p10k configure`-style interactive wizard (`yzconfig`)** — all installed in a single command.

- **Live Animated Header (`yzfetch`):** Continuous true-color shimmer, pulse, or rainbow wave animation (~18 FPS) alongside live-refreshing system stats (OS, CPU, GPU temp/VRAM, RAM bar, Disk, Uptime, IP, Battery). Automatically pauses during commands and stops cleanly whenever long output (like `ls -la`) scrolls the screen — **zero overlap, 100% native scrollback**.
- **Built-in Custom ASCII Text Engine:** Don't want `YZ`? Set any custom handle (`DEV`, `ARCH`, `NEO`, your name, or your own `.txt` ASCII file) with `yzconfig --logo-text "YOURNAME"` — no `figlet` required.
- **Responsive Box File Listing (`yzls`):** `ls` prints an instant, natural-width multi-column rounded box that never truncates filenames or extensions and keeps your prompt immediately ready. Need to browse 1,800+ files in `/bin`? Run `lsv` for a glitch-free alternate-screen scrollable viewer with mouse-wheel support and live resize reflow.
- **Interactive Picker & Autosuggestions:** Type `cd `, `cat `, or `nano ` and press `Tab` for an interactive fuzzy menu (`fzf-tab`) with live colored directory/file previews, plus ghost history autosuggestions (`→`) and smart directory jumping (`z`).
- **5 Built-in Shell Prompt Styles:** Switch Starship prompt themes in one click (`liquid-box`, `minimal`, `powerline`, `pure`, `neon`) with automatic distro icon & hostname detection.

---

## Quick Install

### One-line install (works on Ubuntu, Debian, Mint, Pop!_OS, Arch, CachyOS, Fedora, openSUSE)

```bash
curl -fsSL https://raw.githubusercontent.com/y3tzer/yz-terminal/main/install.sh | bash
```

### Offline / local install

```bash
git clone https://github.com/y3tzer/yz-terminal.git
cd yz-terminal && bash install.sh
```

> Existing `~/.zshrc` and `~/.config/starship.toml` files are automatically backed up with a timestamp (`*.bak.<date>`) before installing.

---

## Interactive Customizer (`yzconfig`)

Run **`yzconfig`** anytime to customize your terminal visually — no manual config editing required:

```bash
yzconfig
```

Or configure directly via CLI flags:

```bash
# Switch animated color theme
yzconfig --theme cyberpunk

# Put your own custom name/handle in animated block ASCII
yzconfig --logo-text "DEV"

# Switch shell prompt style (liquid-box | minimal | powerline | pure | neon)
yzconfig --prompt powerline

# Change animation effect & speed
yzconfig --animation pulse --speed fast

# Pick exactly which PC spec rows to show
yzconfig --specs os,cpu,gpu,ram,disk,uptime,ip

# Toggle `ls` between rounded box and classic eza
yzconfig --ls box

# Reset everything back to default
yzconfig --reset
```

---

## Animated Themes & Custom Logos

Choose from **6 built-in animated true-color palettes** — and combine them with any custom text logo or custom ASCII file (`~/.config/yz-terminal/logo.txt`):

<div align="center">
  <img src="assets/themes.png" alt="YZ Terminal 6 built-in animated themes and custom block ASCII logos" width="880" />
</div>

---

## Shell Prompt Styles

Switch between **5 ready-made Starship prompt styles** with automatic Linux distro icons (`` Ubuntu, `` Arch, `` Fedora, `` Debian, `` Mint, `` NixOS, `` Pop!_OS, `` openSUSE):

<div align="center">
  <img src="assets/prompt-styles.png" alt="YZ Terminal 5 built-in Starship prompt styles" width="880" />
</div>

---

## Commands & Keybindings

| Command / Key | Description |
|---|---|
| `yzconfig` | Open interactive customization wizard (themes, logo, specs, prompt, animation) |
| `ls` | Instant responsive multi-column rounded box (full filenames/extensions, prompt stays ready) |
| `lsv [dir]` | Full-screen scrollable box viewer (`↑↓` / mouse wheel / `PgUp` / `PgDn`, live resize, `q`/`Esc` back) |
| `ll` / `la` | Detailed colored file list with Git status (`eza`) |
| `lt` / `tree` | Colored directory tree (`eza --tree`) |
| `cat <file>` | Syntax-highlighted file viewer (`bat` / `batcat`) |
| `z <folder>` | Jump straight to any visited directory (`zoxide`) |
| `Tab` | Interactive fuzzy file/directory picker with live preview (`fzf-tab`) |
| `→` (Right Arrow) | Accept ghost autosuggestion from history |
| `Ctrl+T` / `Ctrl+R` | Fuzzy search files / command history (`fzf`) |
| `clear` / `Ctrl+L` | Clear terminal & restore animated live header |
| `yzstop` / `yzstart` | Stop / restart the live animated header |
| `yzfetch --loop` | Run standalone animated banner loop (`Ctrl+C` to exit) |

---

## Manual Config Reference

All preferences are stored cleanly in **`~/.config/yz-terminal/config.json`**:

```json
{
  "logo_mode": "yz",
  "logo_text": "YZ",
  "logo_file": "~/.config/yz-terminal/logo.txt",
  "theme": "liquid-glass",
  "animation": "shimmer",
  "speed": "normal",
  "live_header": true,
  "show_divider": true,
  "show_palette_dots": true,
  "specs": ["os", "cpu", "gpu", "ram", "disk", "uptime"],
  "prompt_style": "liquid-box",
  "ls_style": "box"
}
```

Available spec keys: `user`, `os`, `kernel`, `cpu`, `gpu`, `ram`, `disk`, `uptime`, `ip`, `shell`, `battery`.

---

## Supported Distros

| Distro Family | Package Manager | Status |
|---|---|---|
| Ubuntu / Debian / Linux Mint / Pop!_OS / Kali | `apt` | Auto-installed (`eza` binary fallback included for older releases) |
| Arch Linux / CachyOS / EndeavourOS / Manjaro | `pacman` | Auto-installed |
| Fedora / Nobara / RHEL | `dnf` | Auto-installed |
| openSUSE Tumbleweed / Leap | `zypper` | Auto-installed |

---

## What's Included

- **Shell:** Zsh + `zsh-autosuggestions` + `zsh-syntax-highlighting` + `fzf-tab`
- **Prompt:** [Starship](https://starship.rs/) with 5 customizable templates
- **Tools:** `eza`, `bat`, `fzf`, `zoxide`, **JetBrainsMono Nerd Font**
- **Custom Engine:** `yzfetch` (animated live header), `yzls` (responsive box listing), `yzconfig` (interactive customizer)

---

## Uninstall

```bash
bash install.sh --uninstall
```

Your previous `~/.zshrc.bak.*` and `~/.config/starship.toml.bak.*` backups remain untouched.

---

## Contributing & License

Pull requests for new animated themes, prompt styles, and distro improvements are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md).

Released under the [MIT License](LICENSE).
