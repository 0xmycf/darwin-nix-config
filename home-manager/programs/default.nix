{pkgs, ...}: {
  imports = [
    ./neovim
    ./fish
    ./vscode
    ./other-nice-tools.nix
    ./git.nix
    ./kitty.nix
    ./haskell.nix
    ./zed.nix
    ./claude.nix
  ];

  # Saved editor setup; enabling this restores its selected extensions too.
  my.vscode = {
    enable = false;
    editor = "vscodium"; # or "vscode"
    # extensions."ms-python.python" = false;
    # extraExtensions = with pkgs.vscode-extensions; [asvetliakov.vscode-neovim];
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
  };
  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
  };
  programs.ripgrep = {
    enable = true;
    arguments = ["--glob" "!.git/" "--glob" "!dist/" "--glob" "!node_modules/"];
  };

  programs.bat = {
    enable = true;
    config = {
      theme = "ansi";
      italic-text = "always";
    };
  };

  programs.watson = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
  };

  xdg.configFile.linearmouse = {
    source = ../.config/linearmouse;
    recursive = true;
  };

  xdg.configFile.ghostty = {
    source = ../.config/ghostty;
    recursive = true;
  };

  xdg.configFile.rubocop = {
    text = ''
      Style/StringLiterals:
        Enabled: false
        EnforcedStyle: single_quotes
        SupportedStyles:
          - single_quotes
          - double_quotes

      AllCops:
        TargetRubyVersion: 3.4

      Style/StringLiterals:
        Enabled: false

      Layout/EmptyLinesAroundModuleBody:
        EnforcedStyle: empty_lines

      Layout/EmptyLinesAroundClassBody:
        EnforcedStyle: empty_lines

      Layout/EmptyLinesAroundMethodBody:
        Enabled: false

      Layout/EmptyLinesAroundBlockBody:
        Enabled: false
    '';
    target = "rubocop/config.yml";
  };
}
