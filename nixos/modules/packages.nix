{ config, pkgs, nixpkgs-unstable, ... }:

let
  unstable = import nixpkgs-unstable {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in
{
  environment.systemPackages = with pkgs; [
    wget
    git
    git-lfs
    vscode
    python313
    obsidian
    waybar
    dunst
    libnotify
    kitty
    rofi
    networkmanagerapplet
    catppuccin-cursors.mochaDark
    gnome-keyring
    libsecret
    seahorse
    nemo
    # grim
    # slurp
    # swaybg
    # sway-contrib.grimshot
    libreoffice
    wlogout
    #(pkgs.callPackage ../packages/yandex-music {})
    vlc
    trash-cli
    zip
    unzip
    ncdu
    postman
    htop
    hyprpaper
    hyprshot
    tree
    gcc
    starship
    eza
    brightnessctl
    dotnet-sdk_10
  ] ++[
    unstable.protobuf
    unstable.protoc-gen-go
    unstable.protoc-gen-go-grpc
    unstable.sqlc
    unstable.goose
    unstable.golangci-lint
    # unstable.telegram-desktop
    unstable.go_1_26
    unstable.opencode
    unstable.microsoft-edge
    unstable.zed-editor
  ];
}
