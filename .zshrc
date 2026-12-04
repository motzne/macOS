# macOS zsh config (Apple Silicon, ohne oh-my-zsh)
# Einbinden: echo "source ~/Projects/after_work/macOS/.zshrc" >> ~/.zshrc

# --- Basis -------------------------------------------------------------------
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export HOMEBREW_NO_AUTO_UPDATE=1
export CLICOLOR=1
autoload -U add-zsh-hook

# --- History -----------------------------------------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS INTERACTIVE_COMMENTS

# Pfeil hoch/runter: History nach dem bereits getippten Anfang durchsuchen
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey -e
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# --- Completion (inkl. Homebrew-Completions für gh, docker, ...) -------------
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ''

# --- Prompt: Status-Pfeil, Ordner, Git-Branch --------------------------------
autoload -Uz vcs_info
add-zsh-hook precmd vcs_info
zstyle ':vcs_info:git:*' formats ' %F{blue}(%F{red}%b%F{blue})%f'
setopt PROMPT_SUBST
PROMPT='%(?.%F{green}.%F{red})➜%f %F{cyan}%1~%f${vcs_info_msg_0_} '

# --- Aliases -----------------------------------------------------------------
alias zshrc="code ~/.zshrc"
alias o="open ."
alias gco="git checkout"
alias gbranch="git checkout -b"
alias gpull="git pull"
alias gpush="git push"
alias gclone="git clone"

# --- Node (nvm via Homebrew) -------------------------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# Automatisch die Node-Version aus .nvmrc verwenden
if command -v nvm >/dev/null 2>&1; then
  load-nvmrc() {
    local nvmrc_path="$(nvm_find_nvmrc)"
    if [[ -n $nvmrc_path ]]; then
      local wanted="$(nvm version "$(<"$nvmrc_path")")"
      if [[ $wanted == "N/A" ]]; then
        nvm install
      elif [[ $wanted != "$(nvm version)" ]]; then
        nvm use --silent
      fi
    elif [[ "$(nvm version)" != "$(nvm version default)" ]]; then
      nvm use default --silent
    fi
  }
  add-zsh-hook chpwd load-nvmrc
  load-nvmrc
fi

# --- LUKB Proxy & Zertifikate (nur auf dem Firmen-Mac vorhanden) -------------
# Modus auto: Proxy-Variablen nur, wenn AnyConnect verbunden ist.
[ -f ~/.lukb.proxy.conf ] && source ~/.lukb.proxy.conf

# --- Plugins (via Homebrew) --------------------------------------------------
# Vorschläge aus der History in Grau (→ übernimmt), farbige Befehle.
# syntax-highlighting muss als Letztes geladen werden.
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  [ -r "/opt/homebrew/share/$plugin/$plugin.zsh" ] && source "/opt/homebrew/share/$plugin/$plugin.zsh"
done
unset plugin
