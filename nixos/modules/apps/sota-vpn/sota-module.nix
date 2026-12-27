{ config, lib, pkgs, ... }:

let
  pkg = pkgs.callPackage ./sota.nix { };
in
{
  options.services.sota-connect.enable =
    lib.mkEnableOption "Sota Connect VPN daemon (kittend)";

  config = lib.mkIf config.services.sota-connect.enable {
    # юнит запускается с Group=sota-connect — группа должна существовать
    users.groups.sota-connect = { };

    environment.systemPackages = [ pkg ];

    systemd.services.sota-connect = {
      description = "Sota Connect VPN daemon (KittenCore)";
      documentation = [ "https://sotavpn.net/" ];
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      wants = [ "network.target" ];
      unitConfig.StartLimitIntervalSec = 0;

      serviceConfig = {
        Type = "simple";
        Group = "sota-connect";
        ExecStart = "${pkg}/libexec/sota-connect/kittend --state-dir /var/lib/sota-connect --endpoint /run/sota-connect/kittend.sock --socket-group sota-connect";

        RuntimeDirectory = "sota-connect";
        RuntimeDirectoryMode = "0750";
        StateDirectory = "sota-connect";
        StateDirectoryMode = "0710";

        Restart = "on-failure";
        RestartSec = 5;

        NoNewPrivileges = true;
        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        ReadWritePaths = [ "/var/lib/sota-connect" ];
        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" "AF_NETLINK" ];
        CapabilityBoundingSet = [
          "CAP_NET_ADMIN" "CAP_NET_RAW" "CAP_NET_BIND_SERVICE"
          "CAP_CHOWN" "CAP_FOWNER" "CAP_SYS_PTRACE" "CAP_DAC_READ_SEARCH"
        ];
        SystemCallFilter = [ "~open_by_handle_at" "~name_to_handle_at" ];

        StandardOutput = "journal";
        StandardError = "journal";
        SyslogIdentifier = "kittend";
      };
    };
  };
}
