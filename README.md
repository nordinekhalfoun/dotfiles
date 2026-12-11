
<div align="center">

# My ⚡ Dotfiles

### My personal development environment

*Clean, consistent and reproducible across my machines.*

![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![Zed](https://img.shields.io/badge/Zed-084CCF?style=for-the-badge&logo=zedindustries&logoColor=white)
![Zsh](https://img.shields.io/badge/Zsh-F15A24?style=for-the-badge&logo=zsh&logoColor=white)
![Catppuccin](https://img.shields.io/badge/Catppuccin-Macchiato-C6A0F6?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

</div>

---

## 👋 About

Welcome to my personal dotfiles repository!

I'm **Nordine Khalfoun**, a System & Network Engineer
with over 15 years of experience and a macOS enthusiast.

This repository contains my personal configuration
files, customizations, themes and development tools.

The main goal is to maintain a clean, consistent
and reproducible working environment across my machines.

## 🛠️ My environment

| Component | Configuration |
| :--- | :--- |
| 💻 Hardware | Apple MacBook Pro M1 & M2 |
| 🍎 Operating System | macOS |
| 📝 Code Editor | [Zed](https://zed.dev) |
| 🐚 Shell | Zsh |
| 🎨 Color Scheme | Catppuccin Macchiato |
| 🔤 Font | JetBrainsMono Nerd Font |
| 🔀 Version Control | Git & GitHub |

## 📂 Repository structure

```text
dotfiles/
├── zed/
│   └── settings.json
└── README.md
```

## 🚀 Quick start

Clone this repository:

```bash
git clone https://github.com/nordinekhalfoun/dotfiles.git ~/dotfiles
```

### Zed installation

Install Zed using Homebrew:

```bash
brew install --cask zed
```

Install the required font:

```bash
brew install --cask font-jetbrains-mono-nerd-font
```

### Restore Zed configuration

Close Zed before restoring its configuration.

Back up your existing settings:

```bash
mkdir -p ~/.config/zed

if [ -f ~/.config/zed/settings.json ]; then
    cp -p ~/.config/zed/settings.json \
        ~/.config/zed/settings.json.backup-$(date +%Y%m%d-%H%M%S)
fi
```

Restore the configuration:

```bash
cp ~/dotfiles/zed/settings.json ~/.config/zed/settings.json
```

Launch Zed. The configured extensions will be
installed automatically.

## 🎨 Zed configuration

### Features

- Catppuccin Macchiato color scheme
- Catppuccin icon theme extension
- JetBrainsMono Nerd Font
- Automatic extension installation
- Clean startup without session restoration
- Customized editor layout
- AI agent configuration

### Extensions

| Extension | Category |
| :--- | :--- |
| Catppuccin | Color theme |
| Catppuccin Icons | Icon theme |
| CSV | Data |
| Dockerfile | DevOps |
| ENV | Configuration |
| HTML | Web development |
| JSON5 | Configuration |
| Log | System administration |
| PHP | Development |
| PowerShell | Automation |
| SQL | Database |
| Swift | Development |
| TOML | Configuration |
| Windows Batch | Scripting |

All extensions are declared in `settings.json`
using the `auto_install_extensions` setting.

## 🔄 Keeping everything up to date

Pull the latest configuration:

```bash
cd ~/dotfiles
git pull origin main
```

Copy the updated settings to the appropriate
configuration directory, after backing up any
local changes.

## 🗺️ Roadmap

- [x] Zed configuration
- [x] Automatic extension installation
- [ ] Symbolic links
- [ ] Automated installation script
- [ ] Zsh configuration
- [ ] Git configuration
- [ ] Ghostty configuration
- [ ] CMUX configuration

## 🔐 Security

This repository is intended for configuration files only.

Passwords, API tokens, private SSH keys and other
sensitive information must never be committed.

## 👤 Author

**Nordine Khalfoun**

System & Network Engineer · macOS Enthusiast

[![GitHub](https://img.shields.io/badge/GitHub-nordinekhalfoun-181717?style=flat-square&logo=github)](https://github.com/nordinekhalfoun)

---

<div align="center">

Made with ❤️ and ☕ on macOS.

⭐ Feel free to star this repository if you find it useful!

</div>
