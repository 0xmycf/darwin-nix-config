{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.my.vscode;
  marketplaceExtension = spec:
    builtins.head (pkgs.vscode-utils.extensionsFromVscodeMarketplace [spec]);
  extensionPackages = {
    "vscodevim.vim" = pkgs.vscode-extensions.vscodevim.vim;
    "pkief.material-icon-theme" = pkgs.vscode-extensions.pkief.material-icon-theme;
    "ms-toolsai.jupyter" = pkgs.vscode-extensions.ms-toolsai.jupyter;
    "github.copilot-chat" = pkgs.vscode-extensions.github.copilot-chat;
    "github.copilot" = pkgs.vscode-extensions.github.copilot;
    "mechatroner.rainbow-csv" = pkgs.vscode-extensions.mechatroner.rainbow-csv;
    "ms-pyright.pyright" = pkgs.vscode-extensions.ms-pyright.pyright;
    "ms-python.python" = pkgs.vscode-extensions.ms-python.python;
    "Spacegray.Spacegray" = marketplaceExtension {
      name = "Spacegray";
      publisher = "Spacegray";
      version = "0.4.0";
      sha256 = "sha256-0K+01atbqFkqwj/4TRcIiaLji3tZBBsHW5LsLiIzxOg=";
    };
    "k--kato.intellij-idea-keybindings" = marketplaceExtension {
      name = "intellij-idea-keybindings";
      publisher = "k--kato";
      version = "1.7.0";
      sha256 = "sha256-mIcSZANZlj5iO2oLiJBUHn08rXVhu/9SKsRhlu/hcvI=";
    };
  };
  snippetFiles =
    lib.filterAttrs
    (name: type: type == "regular" && lib.hasSuffix ".json" name)
    (builtins.readDir ../../.config/nvim-snippets);
  snippets = lib.mapAttrs' (name: _:
    lib.nameValuePair
    (lib.removeSuffix ".json" name)
    (builtins.fromJSON (builtins.readFile (../../.config/nvim-snippets + "/${name}"))))
  snippetFiles;
  appName =
    if cfg.editor == "vscodium"
    then "VSCodium"
    else "Code";
in {
  options.my.vscode = {
    enable = lib.mkEnableOption "the optional VS Code/VSCodium setup";
    editor = lib.mkOption {
      type = lib.types.enum ["vscodium" "vscode"];
      default = "vscodium";
      description = "Editor to install when my.vscode.enable is true.";
    };
    extensions = lib.mapAttrs (name: _:
      lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Install ${name} when the editor is enabled.";
      })
    extensionPackages;
    extraExtensions = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [];
      description = "Additional nixpkgs or Marketplace extension packages.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.nodejs];
    programs.${cfg.editor} = {
      enable = true;
      profiles.default = {
        extensions =
          lib.concatLists (lib.mapAttrsToList
            (name: package: lib.optional cfg.extensions.${name} package)
            extensionPackages)
          ++ cfg.extraExtensions;
        languageSnippets = snippets;
        keybindings = builtins.fromJSON (builtins.readFile ../../.config/vscode/keybindings.json);
      };
    };

    # Preserve the settings link formerly maintained by rebuild.sh's helper.
    home.file."Library/Application Support/${appName}/User/settings.json".source =
      ../../.config/vscode/settings.json;
  };
}
