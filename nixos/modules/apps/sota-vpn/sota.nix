{ lib
, stdenv
, pkgs
, dpkg
, autoPatchelfHook
, makeWrapper
, alsa-lib
, at-spi2-atk
, at-spi2-core
, cairo
, cups
, curl
, dbus
, gtk3
, libayatana-appindicator
, libX11
, libXcomposite
, libXdamage
, libXext
, libXfixes
, libXrandr
, libdrm
, libgbm
, libsecret
, libxkbcommon
, libxshmfence
, mesa
, nspr
, nss
, pango
, systemd
, xdg-utils
, zlib
}:

stdenv.mkDerivation rec {
  pname = "sota-connect";
  version = "1.0.0";                              # сверните с именем вашего .deb

  src = pkgs.requireFile {
    name = "sota-connect-linux-x64.deb";
    hash = "sha256-ODuOXe4+/urWjGnhzCfZBgEplon3ZOc/2l6hSvufp2U=";
    message = ''
      Файл sota-connect-linux-x64.deb не найден в store Nix.
      Скачайте Sota Connect и добавьте файл в store:
        nix store add-file <путь>/sota-connect-linux-x64.deb
    '';
  };

  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper ];

  # Flutter-клиент: GTK/секреты/трей/curl; libapp.so и kittend статические
  buildInputs = [
    alsa-lib at-spi2-atk at-spi2-core cairo cups curl dbus gtk3
    libayatana-appindicator libsecret
    libX11 libXcomposite libXdamage libXext libXfixes libXrandr
    libdrm libgbm libxkbcommon libxshmfence mesa nspr nss pango
    systemd zlib
  ];

  # Опциональная JNI-часть (libdartjni.so) требует JDK во время выполнения.
  autoPatchelfIgnoreMissingDeps = [ "libjawt.so" "libjvm.so" ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r usr/. $out/
    runHook postInstall
  '';

  postFixup = ''
    # обёртка GUI: /usr/bin/sotavpn в .deb — абсолютный симлинк на /usr/lib,
    # в store он битый, поэтому удаляем его и создаём свою обёртку
    rm -f $out/bin/sotavpn
    makeWrapper $out/lib/sota-connect/sotavpn $out/bin/sotavpn \
      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}

    # .desktop: Exec=/usr/bin/sotavpn %u -> путь в store, %u оставляем
    substituteInPlace $out/share/applications/*.desktop \
      --replace /usr/bin/sotavpn $out/bin/sotavpn
  '';

  meta = with lib; {
    description = "Sota Connect VPN client (KittenCore)";
    platforms = [ "x86_64-linux" ];
    license = licenses.unfree;
  };
}
