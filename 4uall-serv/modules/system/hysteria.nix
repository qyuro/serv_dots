{ pkgs, ... }:

{
  users.groups.hysteria = { };

  users.users.hysteria = {
    isSystemUser = true;
    group = "hysteria";
  };

  systemd.services.hysteria-client = {
    description = "Hysteria 2 Client";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];

    unitConfig.ConditionPathExists = "/etc/hysteria/client.yaml";

    serviceConfig = {
      User = "hysteria";
      Group = "hysteria";

      ExecStart = "${pkgs.hysteria}/bin/hysteria client -c /etc/hysteria/client.yaml";

      Restart = "on-failure";
      RestartSec = "5s";

      StateDirectory = "hysteria";
      WorkingDirectory = "/var/lib/hysteria";
    };
  };
}
