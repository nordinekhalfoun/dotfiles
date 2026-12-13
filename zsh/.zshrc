# Prompt Starship: ---------------------------------------------------
eval "$(starship init zsh)"
export STARSHIP_CONFIG=~/.config/starship/starship.toml
# Fin Starship --------------------------------------------------------

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.

# HIST_STAMPS="dd/mm/yyyy"
HIST_STAMPS="%d/%m/%y %T"

# Would you like to use another custom folder than $ZSH/custom?
ZSH_CUSTOM="$HOME/dotfiles/zsh/custom"

## PLUGINS ----------------------------------------------------
# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(sudo macos alias-finder history zsh-syntax-highlighting copyfile urltools)

## Fin PLUGINS ----------------------------------------------------

zstyle ':omz:lib:directories' aliases no
source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
 if [[ -n $SSH_CONNECTION ]]; then
   export EDITOR='nvim'
 else
   export EDITOR='nano'
 fi

# Pour fixer un pb avec Ghostty:---------------------------------------------------
if [[ "$TERM_PROGRAM" == "ghostty" ]]; then
    export TERM=xterm-256color
fi
# Fin pb Ghostty ------------------------------------------------------------------

# Homebrew ----------------------------------------------------------------------

# Pour NVM : Node Version Manager --------------------------------------------------
export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

export PATH="$HOME/.local/bin:$PATH"

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)


# --- Claude Code : démarrage dans le dossier 00DEV-OPS (ajouté le 2026-11-26) ---
# Pourquoi : Claude Code démarre dans le dossier courant du terminal. En le
# lançant toujours depuis ~/Documents/00DEV-OPS/Claude, on retrouve la mémoire
# des projets quel que soit l'endroit d'où on tape `claude`.
#
# Les parenthèses lancent Claude dans un sous-shell : le terminal reste dans
# son dossier d'origine une fois Claude fermé.
# Pour lancer Claude une fois dans le dossier courant : `command claude`.
claude() {
  (cd ~/Documents/00DEV-OPS/Claude && command claude "$@")
}
# ---


# --- Complétion ssh/scp/sftp/rsync : alias de ~/.ssh/config + known_hosts ---
# Ajouté le 2026-12-03.
# Problème : "ssh hug<Tab>" proposait seulement hugo.xxxx.xx, jamais l'alias hugo2.
# Cause : dans zsh 5.9, _ssh_hosts appelle d'abord _hosts (/etc/hosts + known_hosts)
#   et fait "return" dès qu'il trouve une correspondance ; les "Host" de
#   ~/.ssh/config ne sont lus que si known_hosts ne donne rien pour ce préfixe.
# Solution : fournir une liste unique = alias "Host" (sans jokers * ?) de
#   ~/.ssh/config et de la config OrbStack + noms de known_hosts (sans IP,
#   sans entrées hachées "|1|…", [host]:port ramené à host).
# Effet de bord : /etc/hosts n'est plus proposé pour ces commandes.
# Pour annuler : supprimer ce bloc (sauvegarde : ~/.zshrc.bak-20261203195901).
zstyle -e ':completion:*:(ssh|scp|sftp|rsync):*' hosts 'reply=(
  ${=${${(M)${(f)"$(cat ~/.ssh/config ~/.orbstack/ssh/config 2>/dev/null)"}:#[Hh]ost *}#[Hh]ost }:#*[*?]*}
  ${${${${${(f)"$(<~/.ssh/known_hosts)"}%%[ ,]*}#\[}%%\]*}:#(\|*|[0-9.]##|*:*)}
)'
