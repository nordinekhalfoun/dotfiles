# ~/.oh-my-zsh/custom/aliases.zsh
# Chargé automatiquement par Oh My Zsh après lib/ et plugins/
# → ces alias écrasent ceux d'OMZ en cas de doublon.
# Origine d'un alias : zsh -xic exit 2>&1 | grep "alias 'NOM="

# ── Shell ────────────────────────────────────────────────────────────
alias c="clear"
alias cls="clear"
alias reload="exec zsh"                     # relance propre (vs source ~/.zshrc)

# ── Gestion de ce fichier ────────────────────────────────────────────
alias aliases="cat $ZSH_CUSTOM/aliases.zsh"
alias caliases="code $ZSH_CUSTOM/aliases.zsh"
alias valiases="nvim $ZSH_CUSTOM/aliases.zsh"

# ── Éditeurs & outils ────────────────────────────────────────────────
alias c="code"
alias z="zed"
alias vim="nvim"
alias n="nvim"
alias yy="yazi"
alias f="find . | grep"

# ── GIT ────────────────────────────────────────────────
alias g="git"
alias ga="git add"
alias gb="git branch"


# ── Listing (eza, avec repli sur ls si eza absent) ───────────────────
if (( $+commands[eza] )); then
  alias ls="eza -lh --group-directories-first --icons --hyperlink"   # liste longue
  alias l="eza --group-directories-first --icons"                     # vue courte
  alias ll="ls -a"                                                     # longue + cachés
  alias lt="eza --tree --level=2 --long --icons --git"                # arbre 2 niveaux
  alias lta="lt -a"                                                    # arbre + cachés
else
  alias l="ls -G"
  alias ll="ls -lahG"
fi

# ── Réseau (le spécifique Mac est dans macos.zsh) ──────────────────
alias myip="dig +short myip.opendns.com @resolver1.opendns.com"
