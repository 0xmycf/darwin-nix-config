#! /usr/bin/env bash

# darwin-rebuild switch --flake .?submodules=1#Golden-Delicous

# source: https://gist.github.com/0atman/1a5133b842f929ba4c1e195ee67599d5
#
# I believe there are a few ways to do this:
#
#    1. My current way, using a minimal /etc/nixos/configuration.nix that just imports my config from my home directory (see it in the gist)
#    2. Symlinking to your own configuration.nix in your home directory (I think I tried and abandoned this and links made relative paths weird)
#    3. My new favourite way: as @clot27 says, you can provide nixos-rebuild with a path to the config, allowing it to be entirely inside your dotfies, with zero bootstrapping of files required.
#       `nixos-rebuild switch -I nixos-config=path/to/configuration.nix`
#    4. If you uses a flake as your primary config, you can specify a path to `configuration.nix` in it and then `nixos-rebuild switch —flake` path/to/directory
# As I hope was clear from the video, I am new to nixos, and there may be other, better, options, in which case I'd love to know them! (I'll update the gist if so)

# A rebuild script that commits on a successful build
set -e

# Edit your config
# $EDITOR configuration.nix

ghostty_config="$HOME/.config/ghostty/config"
ghostty_backup="$ghostty_config.bak"
if [[ -e "$ghostty_backup" ]]; then
    ghostty_backup="$ghostty_backup.$(date +%Y%m%d%H%M%S).$$"
fi
echo "Backing up $ghostty_config to $ghostty_backup"
mv "$ghostty_config" "$ghostty_backup" || echo "No ghostty config to backup, continuing..."

# cd to your config dir
pushd ~/.config/nix-darwin/

# # Early return if no changes were detected (thanks @singiamtel!)
# if [[ -z "$(jj diff --name-only 'glob:**/*.nix')" ]]; then
#     echo "No changes detected, exiting."
#     popd
#     exit 0
# fi

snippet_changes=$(jj diff --name-only 'home-manager/.config/nvim-snippets/')
if [[ -n "$snippet_changes" ]]; then
    echo "There are still changes in the nvim-snippets config folder."
    echo "Go to home-manager/.config/nvim-snippets/ and commit the changes."
    echo 'From this repository: jj commit home-manager/.config/nvim-snippets/ -m "Update Neovim snippets"'
    echo 'Push the snippets commit with jj git push using your usual bookmark workflow.'
    exit 1
fi

# Autoformat your nix files
alejandra . &>/dev/null \
  || ( alejandra . ; echo "formatting failed!" && exit 1)

# Shows your changes
jj --no-pager diff --git --context 0 'glob:**/*.nix'

echo "Darwin-Nix Rebuilding..."

# Rebuild, output simplified errors, log trackebacks
sudo darwin-rebuild switch --flake .?submodules=1#Golden-Delicous "$@" || (cat darwin-switch.log | grep --color error && exit 1)

# The system profile is root-owned; listing generations also takes its lock.
current=$(sudo darwin-rebuild --list-generations | grep current)

# Preserve the changeset description and record the successful generation.
# jj commit finalizes @ and creates a fresh working-copy change on top.
description=$(jj log --no-graph -r @ -T 'description')
if [[ -n "$description" ]]; then
    description=$(printf '%s\n\n%s' "$description" "$current")
else
    description=$current
fi
jj commit -m "$description"

# Back to where you were
popd

# Notify all OK!
echo "Darwin-Nix Rebuilt OK!"
