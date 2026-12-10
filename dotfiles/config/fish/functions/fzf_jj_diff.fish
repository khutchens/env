function fzf_jj_diff
    if set --local selection (jj diff $argv --name-only | fzf --preview "jj diff --color=always $argv {}" -m)
        jj diff $argv $selection
    end
end
