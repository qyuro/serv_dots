{ config, lib, ... }:
let
  livekitKeyFile = config.sops.secrets."livekit/keyfile".path;
in
{
  services.matrix-continuwuity = {
    enable = true;
    settings = {
      global = {
        server_name = "4uall.ru";
        port = [ 6167 ];
        address = [
          "127.0.0.1"
          "::1"
        ];

        allow_registration = true;
        suspend_on_register = false;
        new_user_displayname_suffix = "";

        max_request_size = 20000000;

        oauth = {
          compatibility_mode = "hybrid";
        };

        require_auth_for_rendezvous = false;

        well_known = {
          client = "https://matrix.4uall.ru";
          server = "matrix.4uall.ru:443";
        };
        matrix_rtc.foci = [
          {
            type = "livekit";
            livekit_service_url = "https://livekit.matrix.4uall.ru";
          }
        ];
      };
    };
  };

  services.livekit = {
    enable = true;

    keyFile = livekitKeyFile;

    openFirewall = false;

    settings = {
      port = 7880;

      rtc = {
        tcp_port = 7881;
        # udp_port = 7882;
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
    allowedTCPPorts = [ 7881 ];
    # allowedUDPPorts = [ 7882 ];
    allowedUDPPortRanges = [
      {
        from = 30000;
        to = 39999;
      }
    ];
  };
  # Приватный ключ из SOPS.
  sops.secrets."livekit/keyfile" = {
    owner = "root";
    group = "root";
    mode = "0400";
  };
  sops.secrets."continuwuity/recaptcha/site_key" = {
    owner = "root";
    group = "root";
    mode = "0400";
  };
  sops.secrets."continuwuity/recaptcha/private_site_key" = {
    owner = "root";
    group = "root";
    mode = "0400";
  };

  # Передаём приватный ключ через EnvironmentFile.
  sops.templates."continuwuity-recaptcha.env" = {
    content = ''
      CONTINUWUITY_RECAPTCHA_SITE_KEY=${config.sops.placeholder."continuwuity/recaptcha/site_key"}
      CONTINUWUITY_RECAPTCHA_PRIVATE_SITE_KEY=${
        config.sops.placeholder."continuwuity/recaptcha/private_site_key"
      }
    '';

    owner = "root";
    group = "root";
    mode = "0400";
  };

  # systemd загрузит переменную в окружение Continuwuity.
  systemd.services.continuwuity.serviceConfig.EnvironmentFile =
    config.sops.templates."continuwuity-recaptcha.env".path;

  systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS = "4uall.ru";
  systemd.services.lk-jwt-service.environment.LIVEKIT_JWT_BIND = lib.mkForce "127.0.0.1:8080";

}
