function fzf_edit
    set --local preview "batcat --color=always --style=numbers --line-range=:100 {}"

    if set --local selection (bfs -type f (cat .bfsopts 2>/dev/null | tr ' ' '\n') | fzf --preview $preview -m)
        $EDITOR $selection
    end
end
