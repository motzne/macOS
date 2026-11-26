# macOS setup

My personal guide for a good macOS setup (Stand: 2026-11, Apple Silicon)

![macOS](assets/macOS_header.jpg)

## Quick start

```bash
# 1. Homebrew installieren: https://brew.sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Repo klonen
mkdir -p ~/Projects/after_work && cd ~/Projects/after_work
git clone <repo-url> macOS

# 3. Alles aus dem Brewfile installieren (Formulae, Casks, VS Code Extensions, npm global)
brew bundle --file=~/Projects/after_work/macOS/Brewfile

# 4. zsh-Konfiguration einbinden
echo "source ~/Projects/after_work/macOS/.zshrc" >> ~/.zshrc

# 5. Node installieren (nvm kommt via Brewfile)
nvm install node && nvm alias default node

# 6. Dock anordnen
~/Projects/after_work/macOS/dock/restore-dock.sh
```

## Homebrew

Die vollständige Liste steht im [`Brewfile`](Brewfile). Aktualisieren mit:

```bash
brew bundle dump --file=~/Projects/after_work/macOS/Brewfile --force
```

### Formulae (CLI)

- `docker` – Container
- `gh` – GitHub CLI
- `herdr` – Agent multiplexer im Terminal
- `nvm` – Node-Versionen
- `opencode` – AI coding agent im Terminal
- `python@3.15`

### Casks (Apps)

- [1Password](https://1password.com/) – Password manager
- [AppCleaner](https://freemacsoft.net/appcleaner/) – Apps sauber deinstallieren
- [Brave Browser](https://brave.com/)
- [Citrix Workspace](https://www.citrix.com/downloads/workspace-app/)
- [Claude](https://claude.ai/download) – Desktop-App
- [Copilot CLI](https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli)
- [FluidVoice](https://altic.dev/fluid) – Offline-Diktat
- [macshot](https://github.com/sw33tLie/macshot) – Screenshots & Screen Recording
- [PureSnitch](https://github.com/momenbasel/puresnitch) – Application firewall (Tap `momenbasel/puresnitch`)
- [Visual Studio Code](https://code.visualstudio.com/)

### VS Code Extensions & npm global (ebenfalls im Brewfile)

- VS Code: `anthropic.claude-code`, `sst-dev.opencode`
- npm: `@caveman-ai/cli`, `pnpm`

## Nicht über Homebrew installiert

### App Store

- GarageBand
- iMovie
- Keynote, Numbers, Pages (Creator Studio)

### Manuell / eigener Installer

- [oMLX](https://github.com/jundot/omlx) ([Releases](https://github.com/jundot/omlx/releases)) – lokale MLX-Modelle; der Installer trägt den CLI-Pfad (`~/.omlx/bin`) selbst in `~/.zshrc` ein
- [Claude Code](https://claude.com/claude-code) – `curl -fsSL https://claude.ai/install.sh | bash` (installiert nach `~/.local/bin/claude`)

## zsh

Kein oh-my-zsh, kein Prompt-Framework. Die [`.zshrc`](.zshrc) im Repo enthält:

- Locale und `HOMEBREW_NO_AUTO_UPDATE`
- Git-Aliases (`gco`, `gbranch`, `gpull`, `gpush`, `gclone`), `o` (Finder öffnen), `zshrc` (in VS Code öffnen)
- nvm inkl. automatischem Wechsel der Node-Version anhand einer `.nvmrc`

Maschinenspezifisches (z.B. der oMLX-Pfad) bleibt in der lokalen `~/.zshrc`.

## Dock

[`dock/restore-dock.sh`](dock/restore-dock.sh) setzt die Anordnung (rechts, Icon-Grösse 40):

1. Systemeinstellungen
2. Aktivitätsanzeige
3. Visual Studio Code
4. Terminal
5. 1Password
6. Brave Browser
7. Safari

Rechts davon die Ordner: Downloads, Programme.

## Security

- A very good Security Hardening Guide. Credit to [drduh](https://github.com/drduh/macOS-Security-and-Privacy-Guide)

## Archiv (altes Setup)

Aus dem früheren Intel-/Firmen-Setup, nicht mehr Teil des Standards:
`powerline-shell/`, `xbar/`, `bin/npmStartFromDir.sh`, `vscode-extensions.list.txt`
(VS Code Extensions werden jetzt im `Brewfile` gepflegt).
