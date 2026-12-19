function fzf_cd_up
    if not set --query FZF_CD_PREVIEW_CMD
        set FZF_CD_PREVIEW_CMD "ls {}"
    end

    if set --local selection (ls_parents | fzf --preview $FZF_CD_PREVIEW_CMD)
        echo cd $selection
    end
end
