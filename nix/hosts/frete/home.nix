{ config, pkgs, ... }:
let 
  gitPersonalDirs = [
    "~/dotfiles/"
    "~/Documents/bag/"
    "~/code/c-essentials-1/"
  ];
in {
  home.username = "yurihummel";
  home.homeDirectory = "/home/yurihummel";

  nixpkgs.config.allowUnfree = true;

  imports = [
    ../../modules/git.nix
    ../../modules/lsp.nix
    ../../modules/x11.nix
    ../../modules/user.nix
    ../../modules/foot.nix
    ../../modules/helix.nix
    ../../modules/herdr.nix
    ../../modules/neovim.nix
    ../../modules/alacritty.nix
  ];

  services.ssh-agent.enable = true;

  programs.git = {
    settings.user = {
      name = "Yuri Nana Hummel";
      email = "yuri.hummel@fretebras.com.br";
    };

    includes = builtins.map (dir: {
      condition = "gitdir:${dir}";
      contents = {
        user = {
          name = "Yuri Nana Hummel";
          email = "yurihummel.dev@gmail.com";
        };
      };
    }) gitPersonalDirs;
  };

  gtk = {
    enable = true;
      theme.name = "Yaru-dark"; # Default Ubuntu dark theme
      iconTheme.name = "Yaru";
      cursorTheme.name = "Yaru";
  };

  home.packages = with pkgs; [
    obsidian

    # devops
    kubectl
    lazydocker
    freelens-bin
    velero
    glab

    mongosh
    grpcurl
    jq
    yq-go
  ];

  home.file = {
  };

  home.sessionVariables = {
    FRETE = "true";
    FLAKE_PATH = "/home/yurihummel/dotfiles/nix#frete";
    WALLPAPER = "/home/yurihummel/Pictures/Wallpapers/chillhop.com-cosy_retreat.png";
    DEFAULT_BROWSER = "google-chrome";
    EDITOR = pkgs.lib.mkForce "hx";
    VISUAL = pkgs.lib.mkForce "hx";
  };

  programs.home-manager.enable = true;

  fonts.fontconfig.enable = true;

  # Export desktop binaries
  targets.genericLinux.enable = true; # Use this if you are NOT on NixOS (e.g., Ubuntu, Arch)
  xdg.enable = true;                  # Ensures XDG directories are managed properly

  home.stateVersion = "26.05";
}
