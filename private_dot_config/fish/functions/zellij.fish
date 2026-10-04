function zellij --description "Smart Zellij wrapper that assigns project-specific session names"
    set -l subcommands options setup web action ac list-sessions ls list-aliases la attach a watch w kill-session k delete-session d kill-all-sessions ka delete-all-sessions da run r plugin p edit e pipe subscribe help convert-config convert-layout convert-theme

    # 1. If any flags or known subcommands are provided, pass through directly
    if test (count $argv) -gt 0
        if string match -qr "^-" -- "$argv[1]"; or contains -- "$argv[1]" $subcommands
            command zellij $argv
            return $status
        end
    end

    # 2. Determine target session name and target CWD
    set -l session_name
    set -l target_cwd

    if test (count $argv) -eq 1
        if test -d "$argv[1]"
            set target_cwd (path resolve "$argv[1]")
            set session_name (path basename "$target_cwd")
        else
            set session_name "$argv[1]"
            set target_cwd "$PWD"
        end
    else if test (count $argv) -eq 0
        set -l git_root (command git rev-parse --show-toplevel 2>/dev/null)
        if test -n "$git_root"
            set session_name (path basename "$git_root")
            set target_cwd "$git_root"
        else if test "$PWD" = "$HOME"
            set session_name "main"
            set target_cwd "$HOME"
        else
            set session_name (path basename "$PWD")
            set target_cwd "$PWD"
        end
    else
        command zellij $argv
        return $status
    end

    # 3. Check if custom layout exists for this session name
    set -l has_layout 0
    if test -f "$HOME/.config/zellij/layouts/$session_name.kdl"
        set has_layout 1
    end

    # 4. Check if session already exists
    set -l session_exists 0
    if command zellij list-sessions --short 2>/dev/null | string match -rq "^$session_name\$"
        set session_exists 1
    end

    # 5. Handle inside Zellij
    if test -n "$ZELLIJ"
        if test "$ZELLIJ_SESSION_NAME" = "$session_name"
            echo "Already inside Zellij session: $session_name"
            return 0
        end

        echo "Switching to session '$session_name'..."
        if test $session_exists -eq 1
            command zellij action switch-session "$session_name"
        else if test $has_layout -eq 1
            command zellij action switch-session --cwd "$target_cwd" --layout "$session_name" "$session_name"
        else
            command zellij action switch-session --cwd "$target_cwd" "$session_name"
        end
        return $status
    end

    # 6. Handle outside Zellij
    if test $session_exists -eq 1
        command zellij attach "$session_name"
    else if test $has_layout -eq 1
        command zellij --session "$session_name" --layout "$session_name" options --default-cwd "$target_cwd"
    else
        command zellij --session "$session_name" options --default-cwd "$target_cwd"
    end
end
