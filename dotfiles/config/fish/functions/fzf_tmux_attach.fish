function fzf_tmux_attach
    # Colorize the session names
    set --local regex 's/\([^:]\+\):/\x1b[32m\1\x1b[0m:/'

    if set --local session (tmux list-sessions | sed $regex | fzf --ansi)
        tmux attach -t (echo $session | grep -o '^[^:]\+')
    end
end
