function fzf_cd
    if not set --query FZF_CD_PREVIEW_CMD
        set FZF_CD_PREVIEW_CMD "ls {}"
    end

    if set --local selection (fd --follow --type=d | fzf --preview $FZF_CD_PREVIEW_CMD)
        echo cd $selection
    end
end
