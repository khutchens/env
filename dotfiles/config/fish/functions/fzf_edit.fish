function fzf_edit
    # Set this in ~/.local/config.fish to override. For example:
    #     set --global FZF_EDIT_PREVIEW_CMD "bat --color=always --style=numbers --line-range=:100 {}"
    if not set --query FZF_EDIT_PREVIEW_CMD
        set FZF_EDIT_PREVIEW_CMD "cat {}"
    end

    if set --local selection (bfs -L -type f (cat .bfsopts 2>/dev/null | tr ' ' '\n') 2>/dev/null | fzf --preview $FZF_EDIT_PREVIEW_CMD -m)
        $EDITOR $selection
    end
end
