status is-interactive; or return

# Directory listings
alias l   'colorls --almost-all --sort-dirs --git-status'
alias ll  'colorls -l --almost-all --sort-dirs --git-status'
alias lt  'colorls --tree --sort-dirs --git-status'
alias lg  'l | grep'
alias llg 'll | grep'

# Resolve the conf.d symlink once. Only load files from this checkout.
set -l here (path dirname (path resolve (status filename)))
source "$here/git.fish"
source "$here/docker.fish"

# Personal overrides go last.
abbr -a gl  git log --graph --oneline
abbr -a g_  git commit -m

# Local tools
alias pathpp 'printf "%s\\n" $PATH'
abbr -a t    touch
abbr -a md   mkdir -p
abbr -a e    exit
# Use macOS trash even when a Homebrew command shares its name.
abbr -a th   /usr/bin/trash -s
abbr -a n    node
abbr -a p    python
abbr -a c    cargo
abbr -a cr   cargo run
abbr -a cb   cargo build
abbr -a k    kubectl
abbr -a kc   kubectx
abbr -a kn   kubens
abbr -a kf   sudo -E kubefwd svc
abbr -a hm   helm
abbr -a hml  helm list
abbr -a hmx  helm uninstall
