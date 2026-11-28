{config, ...}: let
  repoConfig = "${config.home.homeDirectory}/.config/nix-darwin/home-manager/.config/zed";
in {
  # Only the hand-written config files are managed. ~/.config/zed also holds
  # Zed's own state (conversations, embeddings, prompts, ...), so the directory
  # itself must stay a normal directory.
  #
  # Out-of-store symlinks keep the files writable: changes made through Zed's
  # settings UI land directly in this repository.
  xdg.configFile."zed/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${repoConfig}/settings.json";
  xdg.configFile."zed/keymap.json".source =
    config.lib.file.mkOutOfStoreSymlink "${repoConfig}/keymap.json";
}
