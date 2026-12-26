# Based on the Oh My Zsh git plugin. Personal mappings live in aliases.fish.

# Git
abbr -a g 'git'
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gam 'git am'
abbr -a gama 'git am --abort'
abbr -a gamc 'git am --continue'
abbr -a gams 'git am --skip'
abbr -a gamscp 'git am --show-current-patch'
abbr -a gap 'git apply'
abbr -a gapa 'git add --patch'
abbr -a gapt 'git apply --3way'
abbr -a gau 'git add --update'
abbr -a gav 'git add --verbose'
abbr -a gb 'git branch'
abbr -a gbD 'git branch --delete --force'
abbr -a gba 'git branch --all'
abbr -a gbd 'git branch --delete'
abbr -a gbg 'LANG=C git branch -vv | grep ": gone\\]"'
abbr -a gbgD 'LANG=C git branch --no-color -vv | grep ": gone\\]" | cut -c 3- | awk \'{print $1}\' | xargs git branch -D'
abbr -a gbgd 'LANG=C git branch --no-color -vv | grep ": gone\\]" | cut -c 3- | awk \'{print $1}\' | xargs git branch -d'
abbr -a gbl 'git blame -w'
abbr -a gbm 'git branch --move'
abbr -a gbnm 'git branch --no-merged'
abbr -a gbr 'git branch --remotes'
abbr -a gbs 'git bisect'
abbr -a gbsb 'git bisect bad'
abbr -a gbsg 'git bisect good'
abbr -a gbsn 'git bisect new'
abbr -a gbso 'git bisect old'
abbr -a gbsr 'git bisect reset'
abbr -a gbss 'git bisect start'
abbr -a gc 'git commit --verbose'
abbr -a gc! 'git commit --verbose --amend'
abbr -a gcB 'git checkout -B'
abbr -a gca 'git commit --verbose --all'
abbr -a gca! 'git commit --verbose --all --amend'
abbr -a gcam 'git commit --all --message'
abbr -a gcan! 'git commit --verbose --all --no-edit --amend'
abbr -a gcann! 'git commit --verbose --all --date=now --no-edit --amend'
abbr -a gcans! 'git commit --verbose --all --signoff --no-edit --amend'
abbr -a gcas 'git commit --all --signoff'
abbr -a gcasm 'git commit --all --signoff --message'
abbr -a gcb 'git checkout -b'
abbr -a gcd 'git checkout $(git_develop_branch)'
abbr -a gcf 'git config --list'
abbr -a gcfu 'git commit --fixup'
abbr -a gcl 'git clone --recurse-submodules'
abbr -a gclean 'git clean --interactive -d'
abbr -a gclf 'git clone --recursive --shallow-submodules --filter=blob:none --also-filter-submodules'
abbr -a gcm 'git checkout $(git_main_branch)'
abbr -a gcmsg 'git commit --message'
abbr -a gcn 'git commit --verbose --no-edit'
abbr -a gcn! 'git commit --verbose --no-edit --amend'
abbr -a gco 'git checkout'
abbr -a gcor 'git checkout --recurse-submodules'
abbr -a gcount 'git shortlog --summary --numbered'
abbr -a gcp 'git cherry-pick'
abbr -a gcpa 'git cherry-pick --abort'
abbr -a gcpc 'git cherry-pick --continue'
abbr -a gcs 'git commit --gpg-sign'
abbr -a gcsm 'git commit --signoff --message'
abbr -a gcss 'git commit --gpg-sign --signoff'
abbr -a gcssm 'git commit --gpg-sign --signoff --message'
abbr -a gd 'git diff'
abbr -a gdca 'git diff --cached'
abbr -a gdct 'git describe --tags $(git rev-list --tags --max-count=1)'
abbr -a gdcw 'git diff --cached --word-diff'
abbr -a gds 'git diff --staged'
abbr -a gdt 'git diff-tree --no-commit-id --name-only -r'
abbr -a gdup 'git diff \'@{upstream}\''
abbr -a gdw 'git diff --word-diff'
abbr -a gf 'git fetch'
abbr -a gfa 'git fetch --all --tags --prune --jobs=10'
abbr -a gfg 'git ls-files | grep'
abbr -a gfo 'git fetch origin'
abbr -a gg 'git gui citool'
abbr -a gga 'git gui citool --amend'
abbr -a ggpull 'git pull origin "$(git_current_branch)"'
abbr -a ggpur 'ggu'
abbr -a ggpush 'git push origin "$(git_current_branch)"'
abbr -a ggsup 'git branch --set-upstream-to=origin/$(git_current_branch)'
abbr -a ghh 'git help'
abbr -a gignore 'git update-index --assume-unchanged'
abbr -a gignored 'git ls-files -v | grep "^[[:lower:]]"'
abbr -a git-svn-dcommit-push 'git svn dcommit && git push github $(git_main_branch):svntrunk'
abbr -a gke 'gitk --all $(git log --walk-reflogs --pretty=%h) &'
abbr -a glg 'git log --stat'
abbr -a glgg 'git log --graph'
abbr -a glgga 'git log --graph --decorate --all'
abbr -a glgm 'git log --graph --max-count=10'
abbr -a glgp 'git log --stat --patch'
abbr -a glo 'git log --oneline --decorate'
abbr -a glod 'git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset"'
abbr -a glods 'git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ad) %C(bold blue)<%an>%Creset" --date=short'
abbr -a glog 'git log --oneline --decorate --graph'
abbr -a gloga 'git log --oneline --decorate --graph --all'
abbr -a glol 'git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset"'
abbr -a glola 'git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset" --all'
abbr -a glolm 'git log $(git_main_branch) --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset"'
abbr -a glols 'git log --graph --pretty="%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%ar) %C(bold blue)<%an>%Creset" --stat'
abbr -a glom 'git log --oneline --decorate --color $(git_main_branch)..'
abbr -a gluc 'git pull upstream $(git_current_branch)'
abbr -a glum 'git pull upstream $(git_main_branch)'
abbr -a gm 'git merge'
abbr -a gma 'git merge --abort'
abbr -a gmc 'git merge --continue'
abbr -a gmff 'git merge --ff-only'
abbr -a gmom 'git merge origin/$(git_main_branch)'
abbr -a gms 'git merge --squash'
abbr -a gmtl 'git mergetool --no-prompt'
abbr -a gmtlvim 'git mergetool --no-prompt --tool=vimdiff'
abbr -a gmum 'git merge upstream/$(git_main_branch)'
abbr -a gp 'git push'
abbr -a gpd 'git push --dry-run'
abbr -a gpf 'git push --force-with-lease --force-if-includes'
abbr -a gpf! 'git push --force'
abbr -a gpoat 'git push origin --all && git push origin --tags'
abbr -a gpod 'git push origin --delete'
abbr -a gpr 'git pull --rebase'
abbr -a gpra 'git pull --rebase --autostash'
abbr -a gprav 'git pull --rebase --autostash -v'
abbr -a gpristine 'git reset --hard && git clean --force -dfx'
abbr -a gprom 'git pull --rebase origin $(git_main_branch)'
abbr -a gpromi 'git pull --rebase=interactive origin $(git_main_branch)'
abbr -a gprum 'git pull --rebase upstream $(git_main_branch)'
abbr -a gprumi 'git pull --rebase=interactive upstream $(git_main_branch)'
abbr -a gprv 'git pull --rebase -v'
abbr -a gpsup 'git push --set-upstream origin $(git_current_branch)'
abbr -a gpsupf 'git push --set-upstream origin $(git_current_branch) --force-with-lease --force-if-includes'
abbr -a gpu 'git push upstream'
abbr -a gpv 'git push --verbose'
abbr -a gr 'git remote'
abbr -a gra 'git remote add'
abbr -a grb 'git rebase'
abbr -a grba 'git rebase --abort'
abbr -a grbc 'git rebase --continue'
abbr -a grbd 'git rebase $(git_develop_branch)'
abbr -a grbi 'git rebase --interactive'
abbr -a grbm 'git rebase $(git_main_branch)'
abbr -a grbmi 'git rebase $(git_main_branch) --interactive'
abbr -a grbmia 'git rebase $(git_main_branch) --interactive --autosquash'
abbr -a grbo 'git rebase --onto'
abbr -a grbom 'git rebase origin/$(git_main_branch)'
abbr -a grbs 'git rebase --skip'
abbr -a grbum 'git rebase upstream/$(git_main_branch)'
abbr -a grev 'git revert'
abbr -a greva 'git revert --abort'
abbr -a grevc 'git revert --continue'
abbr -a grf 'git reflog'
abbr -a grh 'git reset'
abbr -a grhh 'git reset --hard'
abbr -a grhk 'git reset --keep'
abbr -a grhs 'git reset --soft'
abbr -a grm 'git rm'
abbr -a grmc 'git rm --cached'
abbr -a grmv 'git remote rename'
abbr -a groh 'git reset origin/$(git_current_branch) --hard'
abbr -a grrm 'git remote remove'
abbr -a grs 'git restore'
abbr -a grset 'git remote set-url'
abbr -a grss 'git restore --source'
abbr -a grst 'git restore --staged'
abbr -a grt 'cd "$(git rev-parse --show-toplevel || echo .)"'
abbr -a gru 'git reset --'
abbr -a grup 'git remote update'
abbr -a grv 'git remote --verbose'
abbr -a gsb 'git status --short --branch'
abbr -a gsd 'git svn dcommit'
abbr -a gsh 'git show'
abbr -a gshs 'git show --stat'
abbr -a gsi 'git submodule init'
abbr -a gsnut 'git status --untracked-files=no'
abbr -a gsps 'git show --pretty=short --show-signature'
abbr -a gsr 'git svn rebase'
abbr -a gss 'git status --short'
abbr -a gst 'git status'
abbr -a gsta 'git stash push'
abbr -a gstaa 'git stash apply'
abbr -a gstall 'git stash --all'
abbr -a gstc 'git stash clear'
abbr -a gstd 'git stash drop'
abbr -a gstl 'git stash list'
abbr -a gstp 'git stash pop'
abbr -a gsts 'git stash show --patch'
abbr -a gstu 'git stash push --include-untracked'
abbr -a gsu 'git submodule update'
abbr -a gsuri 'git submodule update --recursive --init'
abbr -a gsw 'git switch'
abbr -a gswc 'git switch --create'
abbr -a gswd 'git switch $(git_develop_branch)'
abbr -a gswm 'git switch $(git_main_branch)'
abbr -a gta 'git tag --annotate'
abbr -a gts 'git tag --sign'
abbr -a gtv 'git tag | sort -V'
abbr -a gunignore 'git update-index --no-assume-unchanged'
abbr -a gunwip 'git log -1 --format=%s | grep -q -- "--wip--" && git reset HEAD~1'
abbr -a gwch 'git log --patch --abbrev-commit --pretty=medium --raw'
abbr -a gwip 'git add -A && git commit --no-verify --no-gpg-sign --message "--wip-- [skip ci]"'
abbr -a gwipe 'git reset --hard && git clean --force -df'
abbr -a gwt 'git worktree'
abbr -a gwta 'git worktree add'
abbr -a gwtls 'git worktree list'
abbr -a gwtmv 'git worktree move'
abbr -a gwtrm 'git worktree remove'

# Resolve branch names only when a shortcut needs them.
function git_current_branch
    command git symbolic-ref --quiet --short HEAD 2>/dev/null
    or command git rev-parse --short HEAD 2>/dev/null
end
abbr -a current_branch git_current_branch

function git_main_branch
    set -l refs (command git for-each-ref --format='%(refname)' refs/heads refs/remotes/origin refs/remotes/upstream 2>/dev/null)
    or return 1
    if not set -q refs[1]
        # A fresh repository can have an unborn HEAD and no branch refs yet.
        git_current_branch
        return
    end
    for scope in heads remotes/origin remotes/upstream
        for name in main trunk mainline default stable master
            if contains -- refs/$scope/$name $refs
                echo $name
                return
            end
        end
    end
    for remote in origin upstream
        set -l ref (command git symbolic-ref --quiet refs/remotes/$remote/HEAD 2>/dev/null)
        if string match -q "refs/remotes/$remote/*" -- "$ref"
            string replace "refs/remotes/$remote/" '' -- "$ref"
            return
        end
    end
    echo master
    return 1
end

function git_develop_branch
    set -l refs (command git for-each-ref --format='%(refname:strip=2)' refs/heads 2>/dev/null)
    or return 1
    for name in dev devel develop development
        if contains -- $name $refs
            echo $name
            return
        end
    end
    echo develop
    return 1
end

function gbcopy
    set -l ref (git_current_branch); or return
    printf %s "$ref" | pbcopy
end

function grename --argument-names old new
    if test (count $argv) -ne 2; or test -z "$old"; or test -z "$new"; or test "$old" = "$new"
        echo 'Usage: grename old_branch new_branch' >&2
        return 1
    end
    git check-ref-format --branch "$old" >/dev/null; or return
    git check-ref-format --branch "$new" >/dev/null; or return
    git branch -m -- "$old" "$new"; and git push -u origin "$new"; and git push origin --delete "$old"
end

function gbda
    set -l keep (git_current_branch) (git_main_branch) (git_develop_branch)
    for branch in (git for-each-ref --merged --format='%(refname:strip=2)' refs/heads)
        contains -- "$branch" $keep; or git branch -d -- "$branch"
    end
end

function gbds
    set -l base (git_main_branch)
    or set base (git_develop_branch)
    or return 1
    set -l current (git_current_branch)
    for branch in (git for-each-ref --format='%(refname:strip=2)' refs/heads)
        contains -- "$branch" "$base" "$current"; and continue
        set -l parent (git merge-base "$base" "$branch"); or continue
        set -l tree (git rev-parse "$branch^{tree}"); or continue
        set -l squashed (git commit-tree "$tree" -p "$parent" -m _); or continue
        if string match -q -- '- *' (git cherry "$base" "$squashed")
            git branch -D -- "$branch"
        end
    end
end

function gccd --wraps 'git clone'
    git clone --recurse-submodules $argv; or return
    if test -d "$argv[-1]"; and test (count $argv) -gt 1; and not string match -q -- '-*' "$argv[-2]"
        cd -- "$argv[-1]"
    else
        cd -- (string replace -r '\.git$' '' -- (path basename "$argv[-1]"))
    end
end

function gdnolock --wraps 'git diff'
    git diff $argv ':(exclude)package-lock.json' ':(exclude)*.lock'
end

function gdv --wraps 'git diff'
    git diff -w $argv | view -
end

function glp --wraps 'git log'
    set -q argv[1]; and git log --pretty="$argv[1]" $argv[2..]
end

function gtl
    git tag --sort=-v:refname -n --list "$argv[1]*"
end

function gunwipall
    set -l base (git log --grep='--wip--' --invert-grep -1 --format=%H); or return
    test -n "$base"; and test "$base" != (git rev-parse HEAD); and git reset "$base"
end

function work_in_progress
    git -c log.showSignature=false log -1 2>/dev/null | string match -q -- '*--wip--*'; and echo 'WIP!!'
end

function ggl --wraps 'git pull'
    set -q argv[1]; or set argv (git_current_branch); or return 1
    git pull origin $argv
end

function ggu --wraps 'git pull'
    set -q argv[1]; or set argv (git_current_branch); or return 1
    git pull --rebase origin $argv
end

function ggp --wraps 'git push'
    set -q argv[1]; or set argv (git_current_branch); or return 1
    git push origin $argv
end

function ggpnp
    ggl $argv; and ggp $argv
end

function ggf --wraps 'git push'
    set -q argv[1]; or set argv (git_current_branch); or return 1
    git push --force origin $argv
end

function ggfl --wraps 'git push'
    set -q argv[1]; or set argv (git_current_branch); or return 1
    git push --force-with-lease origin $argv
end
