function zp --description "Fuzzy-find project and open/attach in Zellij"
    set -l search_dirs "$HOME/dev/repos" "$HOME/dash0"
    set -l valid_dirs
    for dir in $search_dirs
        if test -d "$dir"
            set -a valid_dirs "$dir"
        end
    end

    set -l candidates
    if test (count $valid_dirs) -gt 0
        set candidates (fd --min-depth 1 --max-depth 1 --type d . $valid_dirs | string replace -r '/$' '')
    end
    if test -d "$HOME/.local/share/chezmoi"
        set -a candidates "$HOME/.local/share/chezmoi"
    end

    if test (count $candidates) -eq 0
        echo "No project directories found."
        return 1
    end

    set -l query "$argv[1]"
    set -l repo (printf '%s\n' $candidates | string replace "$HOME" "~" | fzf --reverse --prompt="Project > " --query="$query")
    test -z "$repo"; and return

    set repo (string replace -r '^~' "$HOME" "$repo")
    set -l session_name (path basename "$repo")
    set -l has_layout 0
    if test -f "$HOME/.config/zellij/layouts/$session_name.kdl"
        set has_layout 1
    end

    set -l session_exists 0
    if command zellij list-sessions --short 2>/dev/null | string match -rq "^$session_name\$"
        set session_exists 1
    end

    if test -n "$ZELLIJ"
        if test "$ZELLIJ_SESSION_NAME" = "$session_name"
            return 0
        end

        if test $session_exists -eq 1
            command zellij action switch-session "$session_name"
        else if test $has_layout -eq 1
            command zellij action switch-session --cwd "$repo" --layout "$session_name" "$session_name"
        else
            command zellij action switch-session --cwd "$repo" "$session_name"
        end
    else
        if test $session_exists -eq 1
            command zellij attach "$session_name"
        else if test $has_layout -eq 1
            command zellij --session "$session_name" --layout "$session_name" options --default-cwd "$repo"
        else
            command zellij --session "$session_name" options --default-cwd "$repo"
        end
    end
end
