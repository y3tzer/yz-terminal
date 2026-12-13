# YZ Terminal

Cross-distro Linux terminal setup: **Zsh + Starship + animated live `YZ` header (`yzfetch`) + responsive multi-column box `ls`/`lsv` (`yzls`) + `eza` true-color palette + `bat` + `zoxide` + `fzf-tab` + JetBrainsMono Nerd Font**.

Supports **Ubuntu / Debian / Linux Mint / Pop!_OS (`apt`)**, **Fedora (`dnf`)**, **Arch / CachyOS / EndeavourOS / Manjaro (`pacman`)**, and **openSUSE (`zypper`)**.

## Quick Install (1 Command)

### Online (dari GitHub)
```bash
curl -fsSL https://raw.githubusercontent.com/y3tzer/yz-terminal/main/install.sh | bash
```

### Offline / dari Drive SATA (`YetZer`)
```bash
cd /run/media/$USER/YetZer/yz-terminal && bash install.sh
```

> Config lama (`~/.zshrc` dan `~/.config/starship.toml`) otomatis di-backup dengan timestamp sebelum ditimpa.

## Fitur & Shortcut

| Command / Key | Fungsi |
|---|---|
| `ls` | List file/folder berwarna + ikon dalam box rounded multi-kolom (auto-fit tanpa motong nama/ekstensi, prompt langsung muncul) |
| `lsv` | Viewer box interaktif full-scroll (`↑↓` / mouse wheel / `PgUp` / `PgDn`, auto-resize kolom saat minimize/fullscreen, `q`/`Esc` keluar) |
| `ll` / `la` | List detail lengkap + Git status (`eza`) |
| `lt` / `tree` | Tampilan pohon folder berwarna |
| `cat <file>` | Baca file dengan syntax highlighting (`bat`) |
| `z <folder>` | Lompat cepat ke folder mana saja (`zoxide`) |
| `Tab` | Popup picker interaktif + preview isi file/folder (`fzf-tab`) |
| `→` (Panah kanan) | Terima ghost autosuggestion dari history |
| `Ctrl+T` / `Ctrl+R` | Fuzzy search file / history command |
| `yzstop` / `yzstart` | Matikan / nyalakan animasi live header `YZ` |
| `yzfetch --loop` | Mode screensaver animasi logo `YZ` |

## Struktur Repo

- `install.sh` — Cross-distro installer otomatis
- `config/zshrc` — Konfigurasi Zsh, Liquid-Glass `LS_COLORS`/`EZA_COLORS`, `fzf-tab`, dan hook live header
- `config/starship.toml` — Prompt 2-baris dengan auto-detect ikon distro & hostname
- `bin/yzfetch` — Header animasi shimmer `YZ` (~18 fps) + info PC live (OS, CPU, GPU, RAM, Disk, Uptime)
- `bin/yzls` — Multi-kolom responsive rounded box (`ls`) & alternate-screen scrollable box (`lsv`)
