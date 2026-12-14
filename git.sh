# Git Integration
if ! type __git_complete >/dev/null 2>&1; then
    if [ -f /usr/share/bash-completion/completions/git ]; then
        source /usr/share/bash-completion/completions/git
    elif [ -f /usr/share/git/completion/git-completion.bash ]; then
        source /usr/share/git/completion/git-completion.bash
    fi
fi

if [ -f /usr/share/git/completion/git-prompt.sh ]; then
    source /usr/share/git/completion/git-prompt.sh
fi

# Fallback when no system git-prompt is installed (e.g. Git for Windows ships
# no bash completions): keep `$(__git_ps1 ...)` in PS1 from erroring each prompt.
if ! type __git_ps1 >/dev/null 2>&1; then
    __git_ps1() {
        local branch
        branch=$(git symbolic-ref --short HEAD 2>/dev/null) && printf ' (%s)' "$branch"
    }
fi
