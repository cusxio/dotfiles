# mise links bootstrap packages into /opt/homebrew/bin but doesn't touch PATH.
if test -d /opt/homebrew/bin
    fish_add_path --global --move --path /opt/homebrew/bin /opt/homebrew/sbin
end

if test -d $HOME/.local/bin
    fish_add_path --global $HOME/.local/bin
end

if test -d $HOME/.lmstudio/bin
    fish_add_path --global $HOME/.lmstudio/bin
end

if test -d $__fish_config_dir/conf.d/bin
    fish_add_path --global $__fish_config_dir/conf.d/bin
end

set --query XDG_CONFIG_HOME || set --export XDG_CONFIG_HOME $HOME/.config
set --query XDG_CACHE_HOME || set --export XDG_CACHE_HOME $HOME/.cache
set --query XDG_DATA_HOME || set --export XDG_DATA_HOME $HOME/.local/share

set --export MISE_CARGO_HOME $XDG_DATA_HOME/cargo
set --export MISE_RUSTUP_HOME $XDG_DATA_HOME/rustup

set --export MOON_HOME $XDG_DATA_HOME/moon

set --export BUN_INSTALL_CACHE_DIR $XDG_CACHE_HOME/bun

set --export MANPAGER "sh -c 'col -bx | bat -l man -p'"

set --export PNPM_HOME $XDG_DATA_HOME/pnpm
fish_add_path --global $PNPM_HOME
fish_add_path --global $PNPM_HOME/bin

if test -d $HOME/Library/Android/sdk
    set --export ANDROID_HOME $HOME/Library/Android/sdk
    fish_add_path --global $ANDROID_HOME/emulator
    fish_add_path --global $ANDROID_HOME/platform-tools
end

# Needs to be initialize before fisher initialize it
set --export FORGIT_NO_ALIASES 1
