# macOS zsh config (Apple Silicon, ohne oh-my-zsh)
# Einbinden: echo "source ~/Projects/after_work/macOS/.zshrc" >> ~/.zshrc

# --- Basis -------------------------------------------------------------------
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export HOMEBREW_NO_AUTO_UPDATE=1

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
  autoload -U add-zsh-hook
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
