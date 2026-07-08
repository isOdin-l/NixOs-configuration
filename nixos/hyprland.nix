
{ config, lib, pkgs, nixpkgs-unstable, ... }:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  environment.sessionVariables = {
	  # WLR_NO_HARDWARE_CURSORS = "1";
	  NIXOS_OZONE_WL = "1";
	  QT_QPA_PLATFORM = "wayland;xcb";
		GDK_BACKEND = "wayland,x11";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
  };

  hardware.graphics.enable = true;

  xdg.portal.enable = true;
  xdg.portal.extraPortals = with pkgs;[
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
  ];

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  security.pam.services.sddm.enableGnomeKeyring = true;

}
