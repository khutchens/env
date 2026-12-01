# Path
fish_add_path --global /usr/sbin
fish_add_path --global ~/.cargo/bin
fish_add_path --global ~/.env/bin
fish_add_path --global ~/.local/bin

if status is-interactive
    if test $SHLVL -eq 1
        check_env_status
    end
    
    # No greeting on login
    set --global fish_greeting

    # Aliases
    if type -q eza
        alias ls='eza --classify --group-directories-first --smart-group --header'
    end
    abbr --add ll   'ls -l'
    abbr --add la   'ls -a'
    abbr --add lt   'ls -TL2'
    abbr --add ltt  'ls -T'

    abbr --add fdu fzf_cd_up
    abbr --add fd  fzf_cd
    abbr --add fe  fzf_edit
    abbr --add fh  fzf_history
    abbr --add fk  fzf_kill
    abbr --add fs  "screen (find /dev/serial -type l | fzf) 115200"
    abbr --add fb  "bazel query ... | fzf -m"
    abbr --add ft  fzf_tmux_attach
    abbr --add fw  fzf_jj_workspace
    abbr --add tm  "tmux new-session -A -s (realpath --relative-base=$HOME .)"

    if test (uname) = 'Linux'
        abbr --add ip 'ip --color=auto -brief'
    else if test (uname) = 'Darwin'
        abbr --add ip 'ip --color=auto -brief'
    end
    
    # Colors
    set --global fish_color_user    magenta
    set --global fish_color_host    yellow
    set --global fish_color_cwd     magenta
    set --global fish_color_command white --bold

    # Completions
    if type -q jj
        COMPLETE=fish jj | source
    end
    if type -q jj-stack
        jj-stack completion fish --jj-alias stack | source
    end
end

# Configs
if type -q hx
    set --global --export EDITOR hx
    set --global --export HELIX_RUNTIME ~/.local/share/helix/runtime
else
    set --global --export EDITOR vim
end

set --global JJ_WORKSPACE_REPOS ~/dirt/dirt-repo

set local_config ~/.local/config.fish
if test -e $local_config
    source $local_config
end
