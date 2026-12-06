# Directories
alias c='clear && ls'
alias ca='clear'
alias ct='lta'

# working with dev tools
alias ld='lazydocker'
alias lg='lazygit'
alias gb='gobang'

# MPD daemon start (if no other user instance exists)
[ ! -s ~/.config/mpd/pid ] && mpd

# clock-tui
alias tcs='tclock -s 2 stopwatch'
alias tcc='tclock -s 2 clock'

# bashrc
alias rb='source ~/.bashrc'

# move to thesis project
alias tp='cd ~/PycharmProjects/RP-CDiL/'
alias sa='source ~/PycharmProjects/RP-CDiL/.venv/bin/activate'
alias valcode='python -m py_compile'

# uv path
. "$HOME/.local/share/../bin/env"

# intelli shell
eval "$(intelli-shell init bash)"

# tmux
alias tmls='tmux ls'
alias tmnew='tmux new -s'
alias tmback='tmux attach -t'

# Windows 11 vm
alias windows='omarchy-windows-vm'

alias cuan='cd ~/CuanProjects/'
alias winpull='sudo docker compose -f /var/lib/omarchy/windows/docker-compose.yml pull'
alias winup='sudo docker compose -f /var/lib/omarchy/windows/docker-compose.yml up -d'

