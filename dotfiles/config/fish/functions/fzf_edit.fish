function fzf_edit
    if not set --query FZF_EDIT_PREVIEW_CMD
        set FZF_EDIT_PREVIEW_CMD "cat {}"
    end

    if set --local selection (bfs -L -type f (cat .bfsopts 2>/dev/null | tr ' ' '\n') | fzf --preview $FZF_EDIT_PREVIEW_CMD -m)
        $EDITOR $selection
    end
end
