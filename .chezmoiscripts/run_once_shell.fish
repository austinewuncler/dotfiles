#!/usr/bin/env fish

if test \( -f .bashrc -o -f .bash_history -o -f .bash_profile -o -f .bash_logout \)
	rm .bash*
end

if not set --query "$VISUAL"
	set --universal --export VISUAL (command -v nvim)
end

if not set --query "$EDITOR"
	set --universal --export EDITOR "$VISUAL"
end

if not functions --query fisher
	curl --silent --location https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish\
		| source && fisher install jorgebucaran/fisher
	fisher update
end
