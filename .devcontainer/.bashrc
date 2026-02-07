# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi

alias la="ls -la"
alias ll="ls -l"
alias lg="lazygit"
alias gcb="git branch --show-current"
alias gab="git branch --all"
alias lg="/home/geert/lazygit/lazygit"
alias cdg="cd /workspaces/Ansible"

# Export variables
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow'
# Aliases
unset rc
