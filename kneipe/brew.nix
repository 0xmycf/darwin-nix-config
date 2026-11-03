#
# Homebrew manages GUI casks and the official Codex CLI binary.
#
{...}: {
  nix-homebrew.trust.taps = ["abue-ammar/tinycast"];

  homebrew = {
    enable = true;
    global.autoUpdate = false;
    onActivation.autoUpdate = false;
    onActivation.upgrade = false;
    onActivation.cleanup = "uninstall";

    casks = import ./casks.nix;
    # app store apps
    masApps = import ./mas.nix;
    taps = ["abue-ammar/tinycast"];
    brews = import ./brews.nix;
  };
}
