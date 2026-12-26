# dotfiles

Fish on Apple silicon. No shell framework or plugin manager.

## Link on a new Mac

Install Fish and keep this repo at `~/main/dotfiles`. Compare existing files
before linking. The commands below won't overwrite regular files.

```sh
mkdir -p ~/.config/fish/conf.d ~/.config/git
ln -s ~/main/dotfiles/config.fish ~/.config/fish/config.fish
ln -s ~/main/dotfiles/aliases.fish ~/.config/fish/conf.d/aliases.fish
ln -s ~/main/dotfiles/gitconfig ~/.config/git/config
ln -s ~/main/dotfiles/gitignore ~/.config/git/ignore
fish
```

Edit files here or through their links. Run `exec fish` for a fresh session.
Run `git diff` in this checkout to review edits.

## Shortcut reminders

For the full setup, use the [Fish 4 fork](https://github.com/jjangga0214/fish-abbreviation-tips).
Reuse the checkout if it already exists. Link the loader once after linking
the base files above. No plugin manager or copies are needed.

```sh
git clone https://github.com/jjangga0214/fish-abbreviation-tips.git ~/main/fish-abbreviation-tips
ln -s ~/main/dotfiles/abbreviation-tips.fish ~/.config/fish/conf.d/abbreviation-tips.fish
fish
```

In a Git repository, type `git status` to see a `gst` reminder. Type `gst`
and press Enter to run it without a second reminder. The loader only runs
in interactive sessions and skips a missing checkout. Edits in the fork
take effect in a fresh Fish session.

## Fish

- [config.fish](config.fish) sets up paths, finds colorls without starting Ruby
  and enables manual Node switching when fnm is installed. The prompt shows
  the current path and branch without checking for uncommitted changes.
- [aliases.fish](aliases.fish) contains personal shortcuts including the
  colorls aliases `l`, `ll`, `lt`, `lg` and `llg`. Install the Ruby gem and an
  icon font for those. Personal mappings take priority.
- [git.fish](git.fish) and [docker.fish](docker.fish) port shortcuts from
  [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh) and
  [zsh-docker-aliases](https://github.com/jjangga0214/zsh-docker-aliases)
  to Fish. They don't load Zsh or follow upstream changes. Keep personal
  overrides in [aliases.fish](aliases.fish).

Type a shortcut and press Space to inspect the expansion. Use `md a/b` to
create nested directories, `t a/b/file` to run `touch` and `e` to exit Fish.
`th` uses macOS trash and stops at the first error.

`gl` shows the graph log and `g_` starts a commit message.
`dkCls` lists containers, `dkVls` lists volumes and `dkcls` lists Compose
services. Case matters. Legacy `dkm` commands require Docker Machine.

Use `abbr --show` for abbreviations and `alias` for aliases. Abbreviations
expand in interactive input. Use the full commands in scripts. Git and Docker
completions load on demand, as do vendor completions for GitHub CLI and Bun
when installed through Homebrew.

Use `fnm use` for a project with a version file or `fnm exec --using=24 npm test`
for a single command with an installed Node version. Changing directories
doesn't switch versions.

`p` expands to `python` on the current PATH. For a uv project, use
`uv run python` to select its interpreter and virtual environment.

At login Fish puts an active Python environment first, then `~/.local/bin`,
user tools and Homebrew. Subshells keep the relative order of inherited
tool directories. Missing directories are skipped. The Android SDK's
`platform-tools` is a fallback for commands such as `adb` and `fastboot`.

Keep machine-specific settings in `~/.config/fish/conf.d/local.fish`.
Fish history, universal variables and private values stay outside this repo.

## Git

[gitconfig](gitconfig) sets my public commit name and email, the initial
branch (`main`) and the global LF default via [.gitattributes](.gitattributes).
If you reuse these files, change the `[user]` section before linking them.
Git reads `~/.gitconfig` after `~/.config/git/config`, so machine-specific
settings there take precedence. Keep Git LFS filters in `~/.gitconfig`.

Repositories can override individual attributes with rules such as
`*.cmd text eol=crlf` or `*.dat -text`.
To check a path inside a project, run `git check-attr text eol -- path/to/file`.
Commit project-specific rules in that project's own `.gitattributes` so they
apply to collaborators and CI.

### Global ignore rules

Git reads [gitignore](gitignore) through `~/.config/git/ignore` in every
repository. This repo's [.gitignore](.gitignore) also covers Linux, macOS
and Windows metadata before you link the global file. It excludes entire
`.idea/` and `.vscode/` directories and local settings such as `.env`,
`local.fish` and `gitconfig.local`. You can still commit `.env.example`.

The global file is a local copy of the [Toptal template](https://www.toptal.com/developers/gitignore/api/linux,windows,macos,visualstudiocode,jetbrains+all)
with the changes listed at the top. Review those changes before refreshing
the template. To find the rule behind a missing file, run
`git check-ignore -v -- path/to/file`.

## License

[MIT](LICENSE)
