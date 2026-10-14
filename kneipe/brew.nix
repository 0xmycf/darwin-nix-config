#
# homebrew is still used for casks (gui)
#
{...}: {
  nix-homebrew.trust.taps = ["abue-ammar/tinycast"];

  homebrew = {
    enable = true;
    global.autoUpdate = false;
    onActivation.cleanup = "uninstall";

    casks = import ./casks.nix;
    # app store apps
    masApps = import ./mas.nix;
    taps = ["abue-ammar/tinycast"];
    brews = import ./brews.nix;
  };
}
