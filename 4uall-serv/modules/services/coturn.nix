{ config, ... }:

let
  nginxGroup = config.services.nginx.group;
in
{
  # Общий секрет между Prosody и Coturn.
  sops.secrets."turn/secret" = {
    owner = "turnserver";
    group = "turnserver";
    mode = "0400";
  };

  # Файл с переменной окружения для Prosody.
  sops.templates."prosody-turn.env" = {
    content = ''
      TURN_EXTERNAL_SECRET=${config.sops.placeholder."turn/secret"}
    '';

    owner = config.services.prosody.user;
    group = config.services.prosody.group;
    mode = "0400";
  };

  systemd.services.prosody.serviceConfig.EnvironmentFile =
    config.sops.templates."prosody-turn.env".path;

  # Coturn должен читать TLS-сертификат и ключ.
  users.users.turnserver.extraGroups = [
    nginxGroup
  ];

  services.coturn = {
    enable = true;

    listening-port = 3478;
    tls-listening-port = 5349;

    # Диапазон UDP для передачи медиаданных.
    min-port = 40000;
    max-port = 50000;

    realm = "4uall.ru";

    # TURN REST API.
    use-auth-secret = true;
    static-auth-secret-file = config.sops.secrets."turn/secret".path;

    # Уже имеющийся сертификат Let's Encrypt.
    cert = "/var/lib/nginx-certs/fullchain.pem";
    pkey = "/var/lib/nginx-certs/key.pem";

    listening-ips = [
      "192.168.0.138"
    ];

    relay-ips = [
      "192.168.0.138"
    ];

    no-cli = true;
    no-dtls = true;

    extraConfig = ''
      external-ip=188.134.74.44/192.168.0.138
      fingerprint
    '';
  };

  networking.firewall = {
    allowedTCPPorts = [
      3478
      5349
    ];

    allowedUDPPorts = [
      3478
    ];

    allowedUDPPortRanges = [
      {
        from = 40000;
        to = 50000;
      }
    ];
  };
}
