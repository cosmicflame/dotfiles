setup:
	stow --dotfiles -t ~ --stow .

teardown:
	stow --dotfiles -t ~ --delete .

reinstall:
	stow --dotfiles -t ~ --restow .

