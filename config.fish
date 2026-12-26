# macOS can move system paths ahead of user tools at login.
fish_add_path --path ~/.bun/bin ~/.cargo/bin ~/.krew/bin \
    /opt/homebrew/bin /opt/homebrew/sbin
fish_add_path --path --move ~/.local/bin
if test -n "$VIRTUAL_ENV"
    fish_add_path --path --move "$VIRTUAL_ENV/bin"
end
fish_add_path --path --append ~/.local/share/fnm/aliases/default/bin /usr/local/bin \
    ~/Library/Android/sdk/platform-tools ~/Library/Application\ Support/JetBrains/Toolbox/scripts

status is-interactive; or return
set -q EDITOR; or set -gx EDITOR vim

# Fish sorts globs by version. Find colorls without starting Ruby or gem.
if not command -q colorls
    set -l bins /opt/homebrew/lib/ruby/gems/*/bin/colorls
    if set -q bins[1]
        fish_add_path --path --append (path dirname $bins[-1])
    end
end

# Keep version switching explicit. No work on directory changes.
if command -q fnm
    fnm env --shell fish | source
end

# Keep the old arrow and branch. Don't scan the working tree on every prompt.
function fish_prompt
    set -l last_status $status
    set_color green
    test $last_status -eq 0; or set_color red
    printf '➜ '
    set_color cyan
    printf '%s' (prompt_pwd)
    set -l branch (command git symbolic-ref --short -q HEAD 2>/dev/null)
    if test $status -eq 1
        set branch (command git rev-parse --short HEAD 2>/dev/null)
    end
    set_color brblue
    set -q branch[1]; and printf ' (%s)' $branch
    set_color normal
    printf ' '
end
