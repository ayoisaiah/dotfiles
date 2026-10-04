# SHELL initializations
zoxide init fish | source # Better cd
starship init fish | source
mise activate fish | source

# Emit OSC 7 so Zellij knows the current working directory
if test -n "$ZELLIJ"; and status is-interactive
    function __zellij_update_cwd --on-variable PWD --on-event fish_prompt --description 'Emit OSC 7 to notify Zellij of current directory'
        status is-command-substitution; and return
        printf '\e]7;file://%s%s\a' "$hostname" (string escape --style=url $PWD)
    end
    __zellij_update_cwd
end
