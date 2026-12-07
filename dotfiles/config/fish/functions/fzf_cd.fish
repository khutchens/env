function fzf_cd
    set --local preview "eza --classify --group-directories-first --color=always {}"

    if set --local selection (bfs -type d | fzf --preview $preview)
        cd $selection
    end
end
