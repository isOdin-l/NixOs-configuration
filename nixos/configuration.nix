{ config, lib, pkgs, nixpkgs-unstable, ... }:

{
  imports =
    [
      ./modules/core/boot.nix
      ./modules/core/fonts.nix
      ./modules/core/zsh.nix
      ./modules/core/nix-ld.nix

      ./modules/compositors/hyprland.nix
      #./modules/compositors/sway.nix

      ./modules/apps/dunst.nix
      ./modules/apps/tripgo.nix
      ./modules/apps/sota-vpn/sota-module.nix

      ./modules/systemd/tg-ws-proxy.nix
      ./modules/systemd/zapret.nix

      ./modules/packages.nix
      ./hardware-configuration.nix
    ];

  nixpkgs.config.allowUnfree = true;
  programs.virt-manager.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  virtualisation = {
    docker = {
      enable = true;
    };
    libvirtd = {
      onBoot = "ignore";
      onShutdown = "shutdown";
      enable = true;
      allowedBridges = [ "virbr0" "br0" "br1" ];
    };
  };

  # BROWSER
  environment.variables = {
    NIXOS_OZONE_WL = "1";
	  QT_QPA_PLATFORM = "wayland;xcb";
		GDK_BACKEND = "wayland,x11";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    LIBVA_DRIVER_NAME = "iHD";
    BROWSER = "edge";
  };

  # TIME ZONE
  time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  };

  # KEYBOARD
  services.xserver = {
    xkb = {
      layout = "us,ru";
      options = "grp:alt_shift_toggle,caps:escape";
    };
  };

  # Fix shift sticking issue
  services.libinput = {
    enable = true;
    touchpad = {
      naturalScrolling = true;
      tapping = true;
    };
  };

  # SDDM
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  # PIPEWIRE - sound
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    jack.enable = true;
  };

  # USER ACCOUNT
  users.users.isodin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "audio" "video" "plugdev" "input" "docker" "libvirtd" "sota-connect" ];
    hashedPassword = "$6$CmZnTbDq5n2soVZN$.9YqV3Vj9QfQVOPqHmeyog5ZZmYKVO5P/1Z1lslo8tslK2vaN8MeBX7EJyIPVrBNLDd17gzBwc5.WFNi1jRig1";
    shell = pkgs.zsh;
  };

  # BLUETOOTH
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true;
      };
    };
  };
  services.blueman.enable = true;

  # NETWORK
  networking = {
    firewall.enable = true;
    # nftables.enable = true;
    useDHCP = false;
    networkmanager.enable = true;
  };

    programs.localsend = {
      enable = true;
      openFirewall = true;
    };

  services.sota-connect.enable = true;

  system.stateVersion = "25.05";
}
