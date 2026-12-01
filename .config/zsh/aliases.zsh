#!/usr/bin/env zsh
alias j='z'
alias g='lazygit'
alias zsh-update-plugins="find "$ZDOTDIR/plugins" -type d -exec test -e '{}/.git' ';' -print0 | xargs -I {} -0 git -C {} pull -q"
alias nvimrc='nvim ~/.config/nvim/'

alias history='history 1 -1'
# Remarkable (device-specific): configure host/user in ~/.ssh/config, e.g. Host remarkable
# Optionally set REMARKABLE_SSH_TARGET to override the SSH target alias/host.
alias remarkable_ssh='ssh "${REMARKABLE_SSH_TARGET:-remarkable}"'
alias restream='restream -p'

# Colorize grep output (good for log files)
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

# confirm before overwriting something
alias cp="cp -i"
alias mv='mv -i'
#alias rm='rm -i'

alias mpvl='mpv --loop '

# easier to read disk
alias df='df -h'     # human-readable sizes
alias free='free -m' # show sizes in MB

# get top process eating memory
alias psmem='ps auxf | sort -nr -k 4 | head -5'

# get top process eating cpu ##
alias pscpu='ps auxf | sort -nr -k 3 | head -5'

# gpg encryption
# verify signature for isos
alias gpg-check="gpg2 --keyserver-options auto-key-retrieve --verify"
# receive the key of a developer
alias gpg-retrieve="gpg2 --keyserver-options auto-key-retrieve --receive-keys"

# For when keys break
alias archlinx-fix-keys="sudo pacman-key --init && sudo pacman-key --populate archlinux && sudo pacman-key --refresh-keys"

alias mach_java_mode="export SDKMAN_DIR="$HOME/.sdkman" && [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh""

alias m="git checkout master"
alias s="git checkout stable"

alias l="eza -lah --icons"

alias reload="exec zsh"

# Model management
alias llm-list='llm list'
alias llm-server='llm server'
alias llm-start='llm server start'
alias llm-stop='llm server stop'
alias llm-status='llm server status'
alias llm-logs='llm server logs'

# GPU tuning
alias gpu-perf='gpu-tune'
alias gpu-status='cat /sys/class/drm/card*/device/power_dpm_force_performance_level 2>/dev/null || echo "check with sudo"'

