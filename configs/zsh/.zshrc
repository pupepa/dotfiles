
# mise
eval "$(~/.local/bin/mise activate zsh)"

# Customize to your needs...

source $ZDOTDIR/aliases.zsh
source $ZDOTDIR/bundler.zsh
source $ZDOTDIR/cdr.zsh
source $ZDOTDIR/environments.zsh
source $ZDOTDIR/fzf.zsh
source $ZDOTDIR/git.zsh
source $ZDOTDIR/go.zsh
source $ZDOTDIR/cargo.zsh
source $ZDOTDIR/zinit.zsh
source $ZDOTDIR/prompt.zsh

emulate zsh -c "$(direnv export zsh)"

# if (which zprof > /dev/null) ;then
#   zprof
# fi

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk
