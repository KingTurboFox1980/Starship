# Recompile XMonad
alias rec='xmonad --recompile'

# Update Flatpaks
alias flatup='flatpak update'

# Get the WM_CLASS name of a window
alias wname='xprop | grep WM_CLASS'

# Trim Samsung and Crucial NVMe drives
alias trim='sudo fstrim -v / && sudo fstrim -v /mnt/0618d31f-4e05-4fc0-8db1-9d62bebab4d0/'

# Jump to dotfiles repo
alias dot='cd ~/dotfiles'

# Open dotfiles repo on GitHub
alias gitcheck='gh repo view KingTurboFox1980/dotfiles --web >/dev/null 2>&1 &'

# Colorized ls and grep
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Edit with sudo neovim preserving environment
alias v='sudo -E nvim'

# Update XMonad keybinds script (works from any folder)
alias keys="$HOME/.config/scripts/update_xmonad_keys.sh"

# Ookla Speedtest CLI
alias speedtest='speedtest-cli'

alias gitsync="$HOME/.config/scripts/github_sync_check.sh"

# Push latest configs to GitHub (KingTurboFox1980/dotfiles)
syncdots() {
    local SRC="/mnt/0618d31f-4e05-4fc0-8db1-9d62bebab4d0/Endeavour_xmonad"
    if [ ! -d "$SRC" ]; then
        echo "Source folder not found: $SRC (is the drive mounted?)"
        return 1
    fi

    # Copy all files and folders into ~/dotfiles (keeps ~/dotfiles/.git intact)
    cp -a "$SRC"/. ~/dotfiles/
    # Remove any nested .git folders so subfolders upload their actual files
    find ~/dotfiles -mindepth 2 -name '.git' -exec rm -rf {} +

    cd ~/dotfiles || return
    git add -A
    if git diff --cached --quiet; then
        echo "No changes to push."
    else
        git commit -m "Update Endeavour_xmonad $(date '+%Y-%m-%d %H:%M')"
        git push
        echo "Synced to GitHub!"
    fi
    cd - >/dev/null || return
}

