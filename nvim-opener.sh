#!/bin/zsh

LOG_FILE="$HOME/nvim_opener_direct.log"
echo "=== Direct NvimOpener $(date) ===" >> "$LOG_FILE"
echo "Args: $@" >> "$LOG_FILE"

/usr/bin/open -a "iTerm.app" /opt/homebrew/bin/nvim "$@" 2>> "$LOG_FILE"
