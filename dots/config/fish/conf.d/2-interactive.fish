status is-interactive || exit

set --global fish_greeting

abbr --add c clear
abbr --add gst git status

abbr --add gl git log

abbr --add gc git clone

abbr --add --set-cursor='%' gcam 'git commit --amend -m "%"'
abbr --add --set-cursor='%' gcm 'git commit -m "%"'
abbr --add gcane git commit --amend --no-edit

abbr --add gco git checkout
abbr --add gcob git checkout -b
abbr --add gd git diff
abbr --add gdc git diff --cached
abbr --add gdup git diff @{upstream}
abbr --add gp git push

abbr --add gb git branch

alias ...="cd ../.."
alias ....="cd ../../.."

if set -q GHOSTTY_RESOURCES_DIR
    source $GHOSTTY_RESOURCES_DIR/shell-integration/fish/vendor_conf.d/ghostty-shell-integration.fish
end

if type -q lsd
    set -l lsd_opts --group-dirs first

    abbr --add ls "lsd $lsd_opts"
    abbr --add l "lsd $lsd_opts -l"
    abbr --add la "lsd $lsd_opts -a"
    abbr --add lla "lsd $lsd_opts -la"
    abbr --add lt "lsd $lsd_opts --tree"
end

# if type -q claude
#     abbr --add claude claude --dangerously-skip-permissions
# end
