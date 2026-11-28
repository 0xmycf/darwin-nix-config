{config, ...}: let
  repoConfig = "${config.home.homeDirectory}/.config/nix-darwin/home-manager/.config/claude";
in {
  # Only the user-level settings and global instructions are managed.
  # ~/.claude also holds sessions, transcripts, caches and plugin state, none of
  # which belong in this repository.
  home.file.".claude/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${repoConfig}/settings.json";
  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink "${repoConfig}/CLAUDE.md";
}
