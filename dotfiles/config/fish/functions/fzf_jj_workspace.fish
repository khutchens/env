function fzf_jj_workspace
    set --local repos $argv
    if test (count $repos) -eq 0
        set repos $JJ_WORKSPACE_REPOS
    end

    if set --local workspace (jj_workspaces $repos | column --table --separator \t | fzf --ansi)
        cd (echo $workspace | awk '{print $NF}')
    end
end

function jj_workspaces
    for repo in $argv
        jj workspace list                                    \
            --repository $repo                               \
            --template 'if(root, root.relative() ++ "\n")'   \
        | while read root
            echo (set_color cyan)(realpath --relative-base=$HOME $root)(set_color normal)\t$root
        end
    end
end
