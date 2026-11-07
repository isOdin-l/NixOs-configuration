{ pkgs, lib, ... }:

let
  version = "v0.1.2";
  tripgoctl = pkgs.stdenv.mkDerivation {
    pname = "tripgoctl";
    inherit version;

    src = pkgs.fetchurl {
      url = "https://github.com/course-go-autumn-2026/course-infra/releases/download/${version}/tripgoctl_${version}_linux_amd64.tar.gz";
      sha256 = "sha256-ERXwKtcMs1J8XBjoPi5Ui6M3F0BdOhqQ6gvcMhuYYr0=";   # ← без кавычек, заменим после первой попытки
    };

    dontUnpack = true;

    installPhase = ''
      mkdir -p $out/bin
      tar -xzf $src -C $out/bin tripgoctl
      chmod +x $out/bin/tripgoctl
    '';

    meta = with lib; {
      description = "TripGo CLI utility";
      homepage = "https://github.com/course-go-autumn-2026/course-infra";
      platforms = [ "x86_64-linux" ];
    };
  };
in
{
  environment.systemPackages = [ tripgoctl ];
}
