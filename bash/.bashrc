source ~/.config/scripts/customprompt.sh # provides dvcs_function prompt

# Combined prompt from bashrcgenerator and andrewray.me - 2021-11-06
PS1="[\[$(tput sgr0)\]\[\033[38;5;10m\]\t\[$(tput sgr0)\]] \[$(tput sgr0)\]\[\033[38;5;14m\]\u@\h\[$(tput sgr0)\]:\[$(tput sgr0)\]\[\033[38;5;11m\]\w\[$(tput sgr0)\]\$(${dvcs_function})\[$COLOR_RESET\] \[$(tput sgr0)\]\[\033[38;5;10m\]\\$\[$(tput sgr0)\] "


# Brian's custom prompt, designed on https://bashrcgenerator.com - 2021-11-01
#export PS1="[\[$(tput sgr0)\]\[\033[38;5;10m\]\t\[$(tput sgr0)\]] \[$(tput sgr0)\]\[\033[38;5;14m\]\u@\h\[$(tput sgr0)\]:\[$(tput sgr0)\]\[\033[38;5;11m\]\w\[$(tput sgr0)\] \[$(tput sgr0)\]\[\033[38;5;10m\]\\$\[$(tput sgr0)\] \[$(tput sgr0)\]"

# Homebrew - 2021-11-01
eval "$(/opt/homebrew/bin/brew shellenv)"

# bash-completion - 2025-08-09
[[ -r "/opt/homebrew/etc/profile.d/bash_completion.sh" ]] && . "/opt/homebrew/etc/profile.d/bash_completion.sh"

# Add Docker etc to path - 2021-11-01
export PATH="/usr/local/bin:$PATH"

# Add rustup binaries to path - 2025-08-09
export PATH="$PATH:$(brew --prefix rustup)/bin"

# Add Rust Cargo binaries to path - 2024-03-22
export PATH="$PATH:~/.cargo/bin/"

# Import aliases - 2021-11-03
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Node version manager (added before 2025)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Added by LM Studio CLI (lms) - moved from .bash_profile on 2025-08-09
export PATH="$PATH:/Users/brian/.cache/lm-studio/bin"
# End of LM Studio CLI section

# Anaconda Python setup - moved from .bash_profile on 2025-08-09
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# jenv Java version manager - 2025-08-09
export PATH="$HOME/.jenv/bin:$PATH"
eval "$(jenv init -)"

