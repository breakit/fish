if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
#

if status is-interactive
	# Main variables
	set -gx PATH (string match -v -r '^\/mnt\/c' $PATH)

	set -gx EDITOR "nvim"
	set -gx VISUAL "nvim"
	set -gx COLORTERM "truecolor"

	#FZF setup
	fzf --fish | source

	set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --exclude .git"
	set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
	set -gx FZF_ALT_C_COMMAND "fd --type d --hidden --exclude .git"

	set -gx FZF_CTRL_R_OPTS "
		--layout=reverse
		--height=40%"

	set -gx FZF_CTRL_T_OPTS "
		--layout=reverse
		--height=40%
		--preview 'bat -n --color=always --style=numbers --line-range :500 {}'"

	set -gx FZF_ALT_C_OPTS "
		--preview 'eza --tree --icons=auto --color=always {} | head -200'"

	# Fish VIM keybindings
	function fish_user_key_bindings
		if functions -q fzf_key_bindings
			fzf_key_bindings
		end

		bind -M insert \e\x20 accept-autosuggestion
		bind -M default \e\x20 accept-autosuggestion
		bind -M insert \cr fzf-history-widget
		bind -M default \cr fzf-history-widget
	end

	# Fish theme config
	fish_config theme choose "TokyoNight Night"

	# Starship prompt (replaces the previous custom fish_prompt)
	starship init fish | source

	# Standard aliases
	alias preview="fzf --preview 'bat --color=always --style=numbers --line-range :500 {}'"
	alias vim="nvim"
	alias vi="nvim"
	alias grep="rg --smart-case"
	alias find="fd --hidden"

	# Zoxide config
	set -gx _ZO_DATA_DIR $HOME/.local/share/zoxide

	zoxide init fish | source
end

