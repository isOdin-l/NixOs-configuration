# Сгенерировано deb2nix-go 1.1.0 из T3-Code-0.1.17-amd64.deb
# Пакет: t3code 0.1.17 (amd64)
# Бинарник не хранится в git: добавьте его в store один раз:
#   nix store add-file nixos/modules/apps/T3code/T3-Code-0.1.17-amd64.deb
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
, dbus
, gcc-unwrapped
, gtk3
, libX11
, libXcomposite
, libXdamage
, libXext
, libXfixes
, libXrandr
, libdrm
, libgbm
, libxcb
, libxkbcommon
, libxshmfence
, mesa
, nspr
, nss
, pango
, systemd
}:

stdenv.mkDerivation rec {
  pname = "t3code";
  version = "0.1.17";

  src = pkgs.requireFile {
    name = "T3-Code-0.1.17-amd64.deb";
    hash = "sha256-1q7fDO1Fh+VP4nQucd5knK2DiNlL4easZjqHmO95dQc=";
    message = ''
      Файл T3-Code-0.1.17-amd64.deb не найден в store Nix.
      Скачайте T3-Code и добавьте файл в store:
        nix store add-file <путь>/T3-Code-0.1.17-amd64.deb
    '';
  };

  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper ];

  # Зависимости, найденные в ELF-файлах пакета (аналог ldd + маппинг на nixpkgs)
  buildInputs = [
    alsa-lib
    at-spi2-atk
    at-spi2-core
    cairo
    cups
    dbus
    gcc-unwrapped.lib
    gtk3
    libX11
    libXcomposite
    libXdamage
    libXext
    libXfixes
    libXrandr
    libdrm
    libgbm
    libxcb
    libxkbcommon
    libxshmfence
    mesa
    nspr
    nss
    pango
    systemd
  ];

  # Electron-приложения ссылаются на библиотеки, отсутствующие в NEEDED (dlopen)
  autoPatchelfIgnoreMissingDeps = [ "*" ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r usr/. $out/
    cp -r opt/. $out/opt/

    # Абсолютные симлинки из пакета (/usr/..., /opt/...) в store битые — переписываем
    while IFS= read -r -d $'\0' link; do
      target=$(readlink "$link")
      case "$target" in
        /usr/*) ln -sfn "$out/$(printf '%s' "$target" | cut -c6-)" "$link" ;;
        /opt/*) ln -sfn "$out$target" "$link" ;;
      esac
    done < <(find "$out" -type l -print0)
    runHook postInstall
  '';

  postFixup = ''
    # .desktop: /usr/... -> $out/..., /opt/... -> $out/opt/...
    if [ -d "$out/share/applications" ]; then
      find "$out/share/applications" -name '*.desktop' -exec sed -i \
        -e "s|/usr/|$out/|g" -e "s|/opt/|$out/opt/|g" {} +
    fi
    # Exec -> обёртка (сырой бинарник упадёт на Electron-sandbox)
    if [ -f "$out/share/applications/t3code.desktop" ]; then
      sed -i "s|^Exec=.*|Exec=$out/bin/t3code %U|" "$out/share/applications/t3code.desktop"
    fi

    # точка входа в PATH (в deb нет usr/bin — бинарник живёт в /opt).
    # Electron-песочнице нужен setuid chrome-sandbox, чего store Nix не даёт
    # (а путь "T3 Code (Beta)" ломает security.wrappers) — запускаем --no-sandbox
    mkdir -p $out/bin
    makeWrapper "$out/opt/T3 Code (Beta)/t3code" $out/bin/t3code \
      --add-flags "--no-sandbox"
  '';

  meta = with lib; {
    description = "Desktop GUI for coding agents";
    platforms = [ "x86_64-linux" ];
    license = licenses.unfree;
  };
}
