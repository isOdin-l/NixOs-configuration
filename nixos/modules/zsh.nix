{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    shellAliases = {
      ls  = "eza -h --sort=name --group-directories-first";
      ll  = "eza -lh --sort=name --group-directories-first";
      la  = "eza -lah --sort=name --group-directories-first";
      tree = "eza --tree --icons=auto";
      rebuild = "sudo nixos-rebuild switch --flake ~/MyDotfiles#isodin";
      list = "sudo nixos-rebuild list-generations";
      sys-clean = "zsh /home/isodin/MyDotfiles/scripts/clean.sh";
    };
  };
}
