# Optional VS Code / VSCodium

Edit `my.vscode` in `home-manager/programs/default.nix`. The master switch is
currently off. All ten saved extension switches default to on, preserving your
previous selection for when you enable the editor. While the master switch is
off, neither editor nor any of these extension packages is installed by this
module, and its settings links are not managed.
Neovim's separate `vscode-langservers-extracted` package still uses a VSCodium
source archive to obtain language servers; this does not install the editor.

```nix
my.vscode = {
  enable = true;
  editor = "vscodium"; # or "vscode"
  extensions."ms-python.python" = false;
  extensions."ms-toolsai.jupyter" = false;
  extraExtensions = with pkgs.vscode-extensions; [
    asvetliakov.vscode-neovim
  ];
};
```

The available extension switches are:

- `vscodevim.vim`
- `pkief.material-icon-theme`
- `ms-toolsai.jupyter`
- `github.copilot-chat`
- `github.copilot`
- `mechatroner.rainbow-csv`
- `ms-pyright.pyright`
- `ms-python.python`
- `Spacegray.Spacegray`
- `k--kato.intellij-idea-keybindings`

Each is a boolean under `my.vscode.extensions`, using the quoted full ID shown
in the example. `extraExtensions` accepts extension packages; for extensions
outside nixpkgs, append `pkgs.vscode-utils.extensionsFromVscodeMarketplace`
with pinned publisher, name, version, and hash records, as used in `default.nix`.

Saved settings and keybindings stay in `home-manager/.config/vscode/`.
Language snippets come from the JSON files in `home-manager/.config/nvim-snippets/`.
When enabled, Home Manager restores these for the selected editor and includes
Node.js. It manages the settings link previously handled by `vscode.sh`.
`rebuild.sh` no longer invokes that helper. The manual helpers remain available
for explicit use.

These edits take effect on your next normal activation. No rebuild or application
deletion is performed by changing the switch. Existing user data is retained.
The disabled Python extension's debugpy build failure is not patched; enabling
it again on the same dependency pins may encounter that failure.
