if status is-interactive
    set fish_greeting
    zoxide init fish | source
    fzf --fish | source

    export EDITOR="kate -b"
    export VISUAL="kate -b"

    fish_add_path "$HOME/.local/bin/"

    alias ls='eza -l --icons'
    alias la='eza -a --icons'
    alias ll='eza -la --icons'
    alias lo='ll --sort=modified'

    alias rm='trash -v'

    alias hx='helix'

end

# Added by Antigravity CLI installer
set -gx PATH "/home/user/.local/bin" $PATH
