if type -q mise
    if status is-interactive
        mise activate fish | source
    else
        # Same as `mise activate fish --shims | source`, without spawning mise.
        # Tide renders every prompt in a non-interactive fish, so this runs often.
        fish_add_path --global --move --path $XDG_DATA_HOME/mise/shims
    end
end

# These check for tools installed by mise, so they must come after it.
if type -q rg
    set --export RIPGREP_CONFIG_PATH $XDG_CONFIG_HOME/ripgrep/config
end

if type -q nvim
    set --export EDITOR nvim
end

if type -q bat
    set --export MANPAGER "sh -c 'col -bx | bat -l man -p'"
end

if type -q zoxide
    set --export _ZO_DATA_DIR $XDG_DATA_HOME/zoxide
    if status is-interactive
        zoxide init fish | source
    end
end
