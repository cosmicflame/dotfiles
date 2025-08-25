Dotfiles
========

My dotfiles, managed with GNU Stow.

Basic Setup
-----------

- Install GNU stow - `brew install stow`, `apt install stow`, etc.
- Clone this Git repo.
- `cd dotfiles`
- `make setup`

The structure from this repo will now be symlinked into your home directory.

Commands
--------

Setup symlinks from scratch:
    `make setup`

Remove existing symlinks:
    `make teardown`

Remove existing symlinks and then setup from scratch:
    `make reinstall`

