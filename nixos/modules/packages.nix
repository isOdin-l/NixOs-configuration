{ config, pkgs, nixpkgs-unstable, tg-ws-proxy, ... }:

let
  unstable = import nixpkgs-unstable {
    system = pkgs.system;
    config.allowUnfree = true;
  };
  t3code = pkgs.callPackage ./apps/T3code/t3code.nix { };
in
{
  environment.systemPackages = with pkgs; [
    wget
    git
    git-lfs
    python313
    obsidian
    waybar
    libnotify
    # kitty
    ghostty
    btop
    htop
    playerctl
    cliphist
    wl-clipboard
    # rofi
    networkmanagerapplet
    catppuccin-cursors.mochaDark
    gnome-keyring
    libsecret
    seahorse
    # nemo
    pkgs.kdePackages.dolphin
    # grim
    # slurp
    # swaybg
    # sway-contrib.grimshot
    libreoffice
    wlogout
    #(pkgs.callPackage ../packages/yandex-music {})
    yandex-music
    vlc
    trash-cli
    zip
    unzip
    ncdu
    postman
    hyprpaper
    hyprshot
    tree
    gcc
    starship
    eza
    brightnessctl
    dotnet-sdk_10
    tg-ws-proxy.packages.${pkgs.system}.default
    obs-studio
    gnumake
    pavucontrol
    bun
    nodejs
    imv
    openssl
    vicinae
    kubectl
    minikube
    kubernetes-helm
    firefox
    steam-run
    flutter
    nodejs_22
    t3code
  ] ++[
    unstable.protobuf
    unstable.protoc-gen-go
    unstable.protoc-gen-go-grpc
    unstable.sqlc
    unstable.goose
    unstable.golangci-lint
    unstable.telegram-desktop
    unstable.go_1_27
    unstable.opencode
    unstable.microsoft-edge
    unstable.zed-editor
  ];
}
