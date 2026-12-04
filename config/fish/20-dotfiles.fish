if not status is-interactive
    return
end

fish_vi_key_bindings

if command -q zoxide
    zoxide init fish | source
    alias cd z
end
if command -q starship
    starship init fish | source
end

command -q nvim; and alias vim nvim
command -q rg; and alias grep rg
command -q bat; and alias cat bat
command -q eza; and alias ls eza

alias gi 'git init'
alias gs 'git status -sbu'
alias gco 'git checkout'
alias gcob 'git checkout -b'
alias gp 'git push'
alias gm 'git merge'
alias ga 'git add .'
alias gcm 'git commit -m'
alias gca 'git commit --amend'
alias gpl 'git pull'
alias gst 'git stash'
alias gstl 'git stash list'
alias glg 'git log --graph --oneline --decorate --all'
alias grbi 'git rebase -i'
alias grbc 'git rebase --continue'
alias grba 'git rebase --abort'
