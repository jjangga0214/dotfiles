status is-interactive; or return

set -l tips ~/main/fish-abbreviation-tips
test -f "$tips/conf.d/abbr_tips.fish"; or return
contains -- "$tips/functions" $fish_function_path; or set -p fish_function_path "$tips/functions"
source "$tips/conf.d/abbr_tips.fish"
