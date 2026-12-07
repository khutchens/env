function fzf_cd_up
    set --local preview "eza --classify --group-directories-first --color=always {}"

    if set --local selection (ls_parents | fzf --preview $preview)
        cd $selection
    end
end
