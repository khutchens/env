function fzf_cd
    set --local preview "eza --classify --group-directories-first --color=always {}"

    if set --local selection (bfs -L -type d (cat .bfsopts 2>/dev/null | tr ' ' '\n') 2>/dev/null | fzf --preview $preview)
        cd $selection
    end
end
