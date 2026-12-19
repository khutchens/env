# Path
fish_add_path --global /usr/sbin
fish_add_path --global ~/.cargo/bin
fish_add_path --global ~/.env/bin
fish_add_path --global ~/.local/bin

function alias_if -a name target
    if type -q $target
        alias $name=$target
    end
end

function check_command -a command
    if not type -q $command
        echo (set_color yellow)"Command not installed: "(set_color cyan)"$command"(set_color normal)
        return 1
    end
end

if status is-interactive
    # No greeting on login
    set --global fish_greeting

    # Aliases
    abbr --add ll   'ls -l'
    abbr --add la   'ls -a'
    abbr --add lt   'ls -TL2'
    abbr --add ltt  'ls -T'

    abbr --add fcu --function fzf_cd_up
    abbr --add fcd --function fzf_cd
    abbr --add fe  --function fzf_edit

    abbr --add fh  fzf_history
    abbr --add fk  fzf_kill
    abbr --add fs  "screen (find /dev/serial -type l | fzf) 115200"
    abbr --add fb  "bazel query ... | fzf -m"
    abbr --add ft  fzf_tmux_attach
    abbr --add fw  fzf_jj_workspace
    abbr --add fjd fzf_jj_diff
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
end

if check_command fzf
    fzf --fish | source
end

if check_command jj
    COMPLETE=fish jj | source
end

alias_if bat batcat
if check_command bat
    set --local bat_opts \
        --color=always \
        --style=numbers \
        --line-range=:100

    set --global FZF_EDIT_PREVIEW_CMD "bat --color=always --style=numbers --line-range=:100 {}"
end

alias_if fd fdfind
check_command fd

if check_command eza
    set --local eza_opts \
        --classify \
        --group-directories-first \
        --smart-group \
        --header

    alias ls="eza $eza_opts"
    set --global FZF_CD_PREVIEW_CMD "eza $eza_opts --color=always {}"
end

# Configs
if check_command hx
    set --global --export EDITOR hx
    set --global --export HELIX_RUNTIME ~/.local/share/helix/runtime
else
    set --global --export EDITOR vim
end

set local_config ~/.local/config.fish
if test -e $local_config
    source $local_config
end
