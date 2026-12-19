function fzf_edit
    if not set --query FZF_EDIT_PREVIEW_CMD
        set FZF_EDIT_PREVIEW_CMD "cat {}"
    end

    if set --local selection (fd --follow --type=f --color=always | fzf --ansi --preview $FZF_EDIT_PREVIEW_CMD -m)
        echo $EDITOR $selection
    end
end
