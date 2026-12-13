# ~/.oh-my-zsh/custom/macos.zsh
# Alias et réglages spécifiques à macOS.
# Chargé automatiquement par Oh My Zsh (après aliases.zsh, ordre alphabétique).
# Déjà fournis par le plugin OMZ "macos" (ne pas dupliquer ici) :
#   showfiles, hidefiles, ofd, cdf, pfd, quick-look, rmdsstore, freespace, btrestart…

# Ne charge rien si on n'est pas sur macOS (ex. dotfiles partagés avec un Linux)
[[ "$OSTYPE" == darwin* ]] || return

# ── Réseau ───────────────────────────────────────────────────────────
alias ip="ifconfig | grep 'inet '"                                       # IP locales
alias flushdns="sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder"
