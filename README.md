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

# 3. Basis installieren (Formulae, Casks, App Store, VS Code Extensions, npm global)
brew bundle --file=~/Projects/after_work/macOS/Brewfile
#    Nur auf dem privaten Mac zusätzlich:
brew bundle --file=~/Projects/after_work/macOS/Brewfile.private

# 4. zsh-Konfiguration einbinden
echo "source ~/Projects/after_work/macOS/.zshrc" >> ~/.zshrc

# 5. Node installieren (nvm kommt via Brewfile)
nvm install node && nvm alias default node

# 6. Dock anordnen
~/Projects/after_work/macOS/dock/restore-dock.sh
```

Bereits manuell installierte Apps übernimmt brew mit `brew bundle install --adopt`.

## Homebrew

Zwei Listen:

- [`Brewfile`](Brewfile) – **Basis**, auf jedem Mac (privat und Office)
- [`Brewfile.private`](Brewfile.private) – nur privat, zusätzlich zur Basis

Neue Apps von Hand in die passende Datei eintragen (`brew bundle dump` würde alles in eine Datei schreiben). Was fehlt bzw. nicht mehr im Brewfile steht:

```bash
brew bundle check --verbose --file=Brewfile
brew bundle cleanup --file=Brewfile   # zeigt, was installiert, aber nicht gelistet ist
```

### Basis

- CLI: `cloudflared`, `gh`, `herdr`, `mas`, `nvm`, `opencode`, `python@3.15`, `zsh-autosuggestions`, `zsh-syntax-highlighting`
- [1Password](https://1password.com/) (+ `1password-cli`), [AppCleaner](https://freemacsoft.net/appcleaner/), ArtCraft, DeckCraft, [Brave Browser](https://brave.com/), [Bruno](https://www.usebruno.com/) (API-Client), [Citrix Workspace](https://www.citrix.com/downloads/workspace-app/), [Claude](https://claude.ai/download), [Copilot CLI](https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli), [Docker Desktop](https://www.docker.com/products/docker-desktop), [FluidVoice](https://altic.dev/fluid), Logi Options+, [macshot](https://github.com/sw33tLie/macshot), Microsoft 365 (Word, Excel, PowerPoint, Outlook, OneNote, Teams, OneDrive), [Notion](https://www.notion.com/), [PureFence](https://github.com/momenbasel/puresnitch) (ehem. PureSnitch), [Rectangle](https://rectangleapp.com/), Redis Insight, [Visual Studio Code](https://code.visualstudio.com/)
- App Store: Apple Configurator, The Unarchiver, Windows App
- VS Code: Claude Code, Prettier, Auto Rename Tag, Excalidraw, opencode, vscode-pdf, Vue (Official)
- npm: `@caveman-ai/cli`, `@opencode/cli`, `pnpm`

### Privat

- Cyberduck, Google Drive (inkl. Docs/Sheets/Slides), Navigraph Charts, OmniDiskSweeper, Proton Drive/Pass/VPN, qFlipper, Raspberry Pi Imager, Sonos, Spotify, UTM, VirtualBox, Vorssaint, WiFiman
- App Store: Brother P-touch Editor, GarageBand, iMovie

### Manuell / eigener Installer

- [oMLX](https://github.com/jundot/omlx) ([Releases](https://github.com/jundot/omlx/releases)) – lokale MLX-Modelle; der Installer trägt den CLI-Pfad (`~/.omlx/bin`) selbst in `~/.zshrc` ein
- [Claude Code](https://claude.com/claude-code) – `curl -fsSL https://claude.ai/install.sh | bash` (installiert nach `~/.local/bin/claude`)
- Herdr.app (Desktop-App; CLI kommt via Brewfile)
- Basis/Office: Cisco JabberVDI, Microsoft Defender (via Firmen-MDM)
- Privat: Threema Beta, VMware Fusion (Broadcom-Download), Bionic

## Terminal & zsh

Standard ist das macOS-Terminal (kein iTerm2), Panes/Sessions über `herdr`.

Terminal-Einstellung: Profile → Tastatur → **Wahltaste als Meta-Taste verwenden** (⌥←/→ springt wortweise).

Kein oh-my-zsh, kein Prompt-Framework. Die [`.zshrc`](.zshrc) im Repo enthält:

- Locale und `HOMEBREW_NO_AUTO_UPDATE`
- History (geteilt zwischen Tabs, ohne Duplikate), Pfeil hoch/runter sucht nach getipptem Anfang
- Completion mit Menü, Gross-/Kleinschreibung egal, inkl. Homebrew-Completions
- Prompt: `➜` (grün/rot je nach Exit-Code), Ordner, Git-Branch
- Vorschläge aus der History in Grau (`→` übernimmt) und Syntax-Highlighting (Homebrew-Plugins)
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

## Browser-Suchkürzel (Brave / Chrome)

In [`search-engines/search-engines.txt`](search-engines/search-engines.txt) stehen die Website-Suchen (`gx Suchbegriff` in der Adressleiste), pro Zeile `Kürzel | Name | URL` mit `%s` als Platzhalter. Browser vorher beenden, dann:

```bash
search-engines/mac.sh [brave|chrome]           # Mac (Standard: brave)
py search-engines\windows.py [brave|chrome]    # Windows, braucht nur Python, kein Admin
```

Mit `export` am Schluss werden die eigenen Suchen des Browsers im selben Format ausgegeben (z.B. `> search-engines/search-engines.txt`). Gleiches Kürzel wird ersetzt, vorher wird `Web Data.bak` als Backup angelegt. Nur das Profil `Default` wird bearbeitet.

## Security

- A very good Security Hardening Guide. Credit to [drduh](https://github.com/drduh/macOS-Security-and-Privacy-Guide)

## Archiv (altes Setup)

Aus dem früheren Intel-/Firmen-Setup, nicht mehr Teil des Standards:
`powerline-shell/`, `xbar/`, `bin/npmStartFromDir.sh`, `vscode-extensions.list.txt`
(VS Code Extensions werden jetzt im `Brewfile` gepflegt).
