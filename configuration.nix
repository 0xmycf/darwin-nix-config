{
  inputs,
  pkgs,
  ...
}: {
  # Use Nix curl instead of Apple's curl and its separate CA bundle.
  environment.systemPackages = [pkgs.curl];

  # Updated nix-darwin handles eMudhra distrust, including the AAA cross-sign.
  # Do not repeat removed roots here: cacert rejects unknown blacklist entries.
  # https://github.com/NixOS/nixpkgs/issues/576485

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  networking.applicationFirewall = {
    enable = true;
    enableStealthMode = true;
  };

  # Create /etc/zshrc that loads the nix-darwin environment.
  # programs.zsh.enable = true;  # default shell on catalina
  programs.fish.enable = true;

  # DO NOT ENABLE!!! DELETES ALL CURRENT FONTS
  # fonts.fontDir.enable

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 5;

  # The platform the configuration will be used on.
  # if on aarch use aarch64-darwin
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;

  nix.gc = {
    automatic = true;
    interval = {
      Hour = 17;
      Minute = 0;
      Weekday = 1;
    };
    options = "--delete-older-than 30d";
  };
}
