# dotfiles

One setup for Ubuntu, CachyOS and Windows PowerShell 7, managed with
[chezmoi](https://www.chezmoi.io/): Starship prompt, zsh or PowerShell with
matching aliases, and LazyVim.

## Install on a new machine

Setup asks no questions.

### Ubuntu / CachyOS

```sh
# Ubuntu: sudo apt update && sudo apt install -y curl git
# CachyOS: sudo pacman -Syu --needed curl git
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin" init --apply r3v0lution
```

Then log out and back in.

### Windows (PowerShell)

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
winget install --id Git.Git -e
winget install --id twpayne.chezmoi -e
# open a new window, then:
chezmoi init --apply r3v0lution
```

Open **PowerShell 7** (not "Windows PowerShell") afterwards.

`init r3v0lution` means `github.com/r3v0lution/dotfiles`. For any other repo name,
pass the full clone URL instead.

### Font

The install sets **JetBrainsMono Nerd Font** as the default automatically in
Windows Terminal, in GNOME, and in any Linux terminal that uses the system
"monospace" font. If a terminal still shows boxes instead of icons, pick that font in
its own settings (this includes the VS Code terminal). On KDE the install also creates
a **Dotfiles** profile in Konsole with this font and makes it the default; restart
Konsole to see it. Over SSH the
terminal you are sitting at draws the icons, so that machine needs the font too.

A Windows Terminal profile that sets its own font keeps it. Your old
`settings.json` is saved next to it as `settings.json.dotfiles-backup`.

### Neovim

Run `nvim` once and let it download plugins, then run `:checkhealth lazyvim`.

## Everyday use

| Command | What it does |
|---|---|
| `dotup` | Pull the latest from GitHub and apply it |
| `chezmoi edit --apply <file>` | Edit a managed file and apply it |
| `chezmoi add <file>` | Start tracking another file |
| `dotsync "message"` | Collect local edits, show the diff, commit and push |

Run `dotup` before you start editing, so two machines don't drift apart.

**This repo is public.** Never add keys, tokens, `.env` files or anything with
internal addresses you don't want published. Read the diff `dotsync` shows you.

Pushing needs GitHub access on that machine (an SSH key or `gh auth login`).

## Machine-only settings (never synced)

- zsh: `~/.zshrc.local`
- PowerShell: `~/.config/powershell/local.ps1`

## Layout

| Path | Contents |
|---|---|
| `dot_zshrc` | zsh config |
| `dot_config/powershell/profile.ps1` | PowerShell profile |
| `dot_config/starship.toml` | Prompt, shared by both shells |
| `dot_config/fastfetch/config.jsonc` | The system summary shown in a new terminal |
| `dot_local/share/konsole/` | Konsole profile with the font (only where Konsole is installed) |
| `dot_config/nvim/` | LazyVim |
| `.chezmoiscripts/` | Backup, package install and Windows linking |
| `.chezmoiexternal.toml` | Oh My Zsh and zsh plugins |

Existing configs are copied to `~/.dotfiles-backup/` on first run, before chezmoi replaces them.
