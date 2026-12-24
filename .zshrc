# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# comment for plugins (zsh-autosuggestions zsh-syntax-highlighting fzf-tab)

# Load the shell dotfiles needed before oh-my-zsh: env vars, PATH, oh-my-zsh plugin settings
for file in ~/.dotfiles/.{exports,path,omz}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;

# comment for sourcing oh-my-zsh if available
# source $ZSH/oh-my-zsh.sh

# Load the shell dotfiles that must override oh-my-zsh: aliases, key bindings, functions, options
for file in ~/.dotfiles/.{aliases,sources,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;
