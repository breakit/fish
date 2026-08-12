source /usr/share/cachyos-fish-config/cachyos-config.fish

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

	# Configure Git variables
	set -g __fish_git_prompt_showdirtystate 'yes'
    	set -g __fish_git_prompt_showuntrackedfiles 'yes'
    	set -g __fish_git_prompt_char_stateseparator ' '
    	set -g __fish_git_prompt_color_branch magenta
    	set -g __fish_git_prompt_color_dirtystate yellow


	# Configure fish prompt
	function fish_prompt
	    # Cache the exit status code of the last command executed immediately
	    set -l last_status $status

	    # 1. DEFINE COLORS
	    set -l os_color (set_color cyan)
	    set -l dir_color (set_color blue --bold)
	    set -l arrow_color (set_color green)
	    set -l normal (set_color normal)

	    # Change the cursor arrow color to bold red if the last process failed
	    if test $last_status -ne 0
		set arrow_color (set_color red --bold)
	    end

	    # 2. ASSIGN OS ICON
	    # Arch/CachyOS Nerd Font Icon string
	    set -l os_icon ""

	    # 3. PRINT THE TOP PROMPT ROW (OS Icon + Compact Path)
	    # prompt_pwd cleanly handles truncating deeply nested workspace branches
	    echo -n -s $os_color $os_icon " " $dir_color (prompt_pwd) $normal

	    # 4. EXECUTE NATIVE COMPILED GIT EVALUATION
	    # fish_git_prompt handles its own checking and prints nothing if you aren't inside a repo tree
	    # Passing the empty string format prevents standard wrapper parenthesis "()" from drawing around your data
	    fish_git_prompt " %s"

	    # 5. RENDER THE INPUT LINE BREAK AND ARROW
	    echo -e "\n"$arrow_color"❯ "$normal
	end

	# Fish theme config
	fish_config theme choose "TokyoNight Night"

	# Standard aliases
	alias preview="fzf --preview 'bat --color=always --style=numbers --line-range :500 {}'"
	alias vim="nvim"
	alias vi="nvim"
	alias grep="rg --smart-case"
	alias find="fd --hidden"

	# Zoxide config
	set -gx _ZO_DATA_DIR ./local/share/zoxide

	zoxide init | source
end

if status is-interactive
	and not set -q ZELLIJ
	zellij attach dev --create
end

