{ pkgs, tg-ws-proxy, ... }:

let
  proxy = tg-ws-proxy.packages.${pkgs.system}.default;
in
{
  systemd.services.tg-ws-proxy = {
    description = "Telegram WebSocket Proxy";
    wantedBy = [ "multi-user.target" ];
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];

    serviceConfig = {
      Type = "simple";
      Restart = "always";
      RestartSec = 3;

      DynamicUser = true;

      NoNewPrivileges = true;
      PrivateTmp = true;
      ProtectSystem = "strict";
      ProtectHome = true;

      ExecStart = ''
        ${proxy}/bin/tg-ws-proxy \
        --port 2080 \
        --secret 892c9c19059427d17338301dc70c2bec
      '';
    };
  };
}
