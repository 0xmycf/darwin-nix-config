# What has changed

## 2026-11-29

### Added

- Manage the Zed config (`settings.json`, `keymap.json`) and the user-level
  Claude Code config (`settings.json`, `CLAUDE.md`) via
  `home-manager/programs/{zed,claude}.nix`. The files live in
  `home-manager/.config/{zed,claude}` and are linked with out-of-store symlinks
  (like kitty and nvim), so Zed and Claude Code can still write to them. Only
  those files are managed; state such as conversations, sessions, caches and
  backups stays unmanaged. **Security:** the repo copy of the Zed settings has
  a work-project path rule and commented-out local-LLM examples removed; no
  tokens or API keys are present.

### Changed

- Haskell: `home-manager/programs/haskell.nix` and the `haskell` and
  `haskell-simple` flake templates use GHC 9.14 (`haskell.packages.ghc914`),
  which is needed for the HLS 2.15 case-split plugin. Updated the `nixpkgs`,
  `home-manager` and `nix-darwin` flake inputs. Evaluated only; GHC 9.14
  packages are not in the binary cache, so the first rebuild compiles them
  locally. Not activated.

## 2026-11-22

### Changed

- Updated the managed LinearMouse configuration to declare the 0.12.0 schema.
  Validated both existing mouse profiles against the official schema.

## 2026-11-04

### Added

- Added `for-future-me.md` with Nix build sandboxing as a deferred topic.
- Declared Notability, Todoist, and Xcode as managed Mac App Store apps so
  Homebrew cleanup retains them instead of attempting to uninstall them.
- Expanded `AGENTS.md`: use jj when available,
  always update the changelog, and reserve all build activation (including
  `rebuild.sh`) for the human user. Agents may verify builds without activation.

### Changed

- `rebuild.sh` now forwards arguments to `darwin-rebuild switch`, allowing
  invocations such as `./rebuild.sh --option sandbox false`. Verified shell
  syntax with `bash -n`; no rebuild or activation was run.
- Standardized changelog categories to Added, Changed, and Removed; marked
  security-related entries with **Security:**.
- Updated `SECURITY.md` to reflect the removal of the sandbox override.

### Removed

- Removed explicit `nix.settings.sandbox = true`, returning to nix-darwin's
  default after the system build exceeded macOS's sandbox data size limit
  (220,999 bytes versus 65,535). No build or activation was run for this change.

## 2026-11-03

### Changed

- **Security:** Updated flake inputs and selected upstream nixpkgs `staging-next` for Node.js
  24.22.2, Python 3.13.18/3.14.10, and cacert 3.131.1. No local runtime-version
  overrides or older-runtime fallbacks are used.
- **Security:** Made janet-lsp follow the main nixpkgs input, removing its separate 2025 pin.
- **Security:** Replaced the local eMudhra blacklist with the updated nix-darwin mitigation,
  which also covers the AAA cross-sign and handles roots removed by NSS.
- **Security:** Enabled the application firewall, stealth mode, and Nix build sandboxing;
  removed the blanket `allowBroken` permission.
- **Security:** Explicitly kept Homebrew refresh/upgrades manual and disabled automatic macOS
  update installation. Builds do not activate these settings or update GUI apps.
- **Security:** Documented the manual update workflow and trust-store verification.
- Moved Codex from the Nix source package to the official Homebrew binary cask,
  avoiding the upstream source package's missing AWS-LC build dependency.
  Installation and upgrades remain manual.
- **Security:** Built the complete system without activation. Verified the certificate
  mitigation offline and with live TLS checks, tested the Python environment,
  and checked the official Codex archive checksum and CLI version.

## 2026-10-30

### Removed

- Removed `Todoist`
- Removed `Daisy Disk`, it is now installed through their standalone download.

## 2026-10-21

### Added
- System-wide Nix curl and an explicit blacklist of four roots on compromised
  eMudhra intermediate paths. Documented the managed trust store and its limits
  in `SECURITY.md`.

### Changed
- Updated `nixpkgs`, `nix-darwin`, Home Manager, and `rust-overlay` together.
  The selected nixpkgs-unstable revision still has `cacert` 3.126 and Node.js
  24.21.0, so the explicit root blacklist remains necessary; embedded trust
  stores require separate updates.
- Checked all 30 Nix files for syntax errors and evaluated the system derivation
  with only `other-nice-tools.nix` disabled for the diagnostic invocation.
  Full evaluation requires the existing `cabal2nix-teatimer` generator build;
  import-from-derivation builds were explicitly disabled. No build or activation
  was run.

## 2026-10-15

### Removed
- Unused language-server configuration, language snippets, file-pattern handling,
  and the corresponding obsolete README installation note.

### Added
- An ignored `.local-notes/` directory convention for temporary reference and
  migration documents, with repository guidance to keep these out of version
  control while retaining maintained configuration documentation.
- Codex CLI through Home Manager's `pkgs.codex` package.

### Changed
- Run the post-switch generation lookup with `sudo`, since Nix locks the
  root-owned system profile even when listing generations. Keep JJ operations
  unprivileged. This avoids reporting a completed activation as a script failure.
- Made the VS Code/VSCodium setup optional and disabled it. Added editor selection,
  individual toggles for all ten saved extensions, and an additional-extension
  list. Settings, keybindings, snippets, and the editor's Node.js dependency are
  conditional on the master toggle. Removed the rebuild script's unconditional
  settings-helper step; preserved saved configuration and manual helpers.
- Updated the root `nixpkgs` pin and Home Manager together to match updated
  nix-darwin: the renderer supports `--sidebar-depth`, and Fish completions
  extract their generator from Fish 4.9.3 instead of using the removed file.
  This also updates the normal nixpkgs package set. Evaluated the full system
  derivation and verified Fish's script extraction; no build or activation ran.
- Updated only the pinned `nix-darwin` input for Homebrew 7 compatibility.
  Cleanup mode `"uninstall"` now generates `brew bundle --force-cleanup`
  instead of the removed `--cleanup` flag. Evaluated the full system derivation
  with submodules enabled; no build or activation was run.

## 2026-10-14

### Changed
- Updated only `nix-homebrew` and its Homebrew source, from 5.1.14 to 7.0.4,
  to support Tinycast's `postflight_steps.run`; declared the upstream tap's
  trust for the newer Homebrew. No rebuild or activation was run.
- Replaced the Raycast Homebrew cask with `abue-ammar/tinycast/tinycast`
  and declared its upstream tap.

## 2026-10-12

### Added
- `chatgpt` as a Homebrew cask.
- `rust-overlay` following the existing locked `nixpkgs` input.
- Locked only the new overlay input; all existing input revisions are preserved.

### Changed
- Migrated `rebuild.sh` to jj for snippet checks, Nix diffs, and recording a
  successful rebuild; preserved changeset descriptions alongside generation
  metadata and updated the snippet commit/push instructions.
- Documented Chrome as a fallback for VIA's web-based Keychron launcher.
- Pinned Home Manager's Rust toolchain to `1.97.1`, including Cargo, rustfmt,
  Clippy, rust-analyzer, Rust sources, and GeoEngine's requested LLVM tools from
  the same release.
- Pointed `RUST_SRC_PATH` at the pinned toolchain's standard library sources.

### Removed
- Disabled the Homebrew casks `firefox`, `copilot-cli`, `webstorm`,
  `telegram-desktop`, `qgis`, `skim`, and `virtualbox` by commenting them out.

## 2026-03-18

### Changed
- Changed haskell lsp formatting provider from `stylish-haskell` to `fourmolu`
  + fourmolu creates smaller diffs on imports while also applying more unified 
    overall styling

## 2025-11-22

### Removed
- Deleted `oterm` program from `home-manager/home.nix`
- Disabled `ollama`, as it was refusing to build **todo: look into this and fix**

## 2025-07-10

### Added
- Anki as a cask

### Changed
- Renamed migrated casks (neovide, zen, docker)
- Updated flake inputs

## 2025-05-07

### Added

- `ghostty` brew cask
- `ghostty` settings (incl. `dark` and `light` fish functions to change its colortheme)

## 2025-05-05

### Added

- webstorm by jetbrains
- some mac specific configuration in `./mac-settings.nix`

## 2025-04-27

### Removed

- Disabled `ltex` lsp

## 2025-04-26

### Added

- `git` profile for work
- `vscode` now also has a csv extension in path

### Changed

- `vscode.<foo>` to `vscode.profiles.default.<foo>`
- `vscode` now uses `pkgs.vscodium` instead
  + this is also reflected in the shell scripts for fixing vscode

### Removed

- `jetbrains-toolbox` (I manage everything through nix anyway)
- some *todo* annotations
- vscode pvs plugin
  + this does not work on MX chips
  + I would use Lean in the future if I need / want to

## 2025-04-18

### Added

- `nix-homebrew` to pin homebrew to the flake

### Changed

- Changed system from `x86` to `aarch`

### Removed

- `logitech-ghub` since it caused some chmod trouble (installed it manually)
- `R` and the its related things

## 2025-02-17

### Added

- Signal Shifter (mas)
  + this is a replacement for background music, which was buggy

## 2025-02-16

### Removed

- background music
	+ Super buggy. My sounds stops working randomly.
