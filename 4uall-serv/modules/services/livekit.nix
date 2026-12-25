{ config, lib, ... }:
let
  livekitKeyFile = config.sops.secrets."livekit/keyfile".path;
in
{
  services.livekit = {
    enable = true;

    keyFile = livekitKeyFile;

    openFirewall = false;

    settings = {
      port = 7880;

      webhook = {
        api_key = "1bb7fb1b1e3f7c5f7bff";
        urls = [
          "https://matrix.4uall.ru/_tuwunel/livekit/webhook"
        ];
      };
      rtc = {
        tcp_port = 7881;
        use_external_ip = true;
        port_range_start = 30000;
        port_range_end = 39999;
        enable_loopback_candidate = false;
      };

      room.auto_create = false;
    };
  };

  services.lk-jwt-service = {
    enable = true;

    livekitUrl = "wss://livekit.matrix.4uall.ru";

    keyFile = livekitKeyFile;
  };

  networking.firewall = {
    allowedTCPPorts = [
      7881
    ];

    allowedUDPPortRanges = [
      {
        from = 30000;
        to = 39999;
      }
    ];
  };

  # Секрет LiveKit из SOPS
  sops.secrets."livekit/keyfile" = {
    owner = "root";
    group = "root";
    mode = "0400";
  };

  # Настройки JWT-сервиса
  systemd.services.lk-jwt-service.environment = {
    LIVEKIT_FULL_ACCESS_HOMESERVERS = "4uall.ru";
    LIVEKIT_JWT_BIND = lib.mkForce "127.0.0.1:8080";
  };
}
