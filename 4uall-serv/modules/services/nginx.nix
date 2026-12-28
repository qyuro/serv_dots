{
  services.nginx = {
    enable = true;

    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    virtualHosts."4uall.ru" = {
      # Только HTTPS, без HTTP-редиректа.
      onlySSL = true;

      # Сертификат, которым управляет Lego.
      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."/xmpp-websocket" = {
        proxyPass = "http://127.0.0.1:5280";
        proxyWebsockets = true;

        extraConfig = ''
          proxy_read_timeout 900s;
        '';
      };

      locations."/file_share" = {
        proxyPass = "http://127.0.0.1:5280";

        extraConfig = ''
          client_max_body_size 110m;
          proxy_read_timeout 300s;
          proxy_send_timeout 300s;
        '';
      };
    };
    virtualHosts."matrix.4uall.ru" = {
      onlySSL = true;
      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."/" = {
        proxyPass = "http://127.0.0.1:6167";

        extraConfig = ''
          proxy_buffering off;
          client_max_body_size 20m;
          proxy_read_timeout 600s;
          proxy_send_timeout 600s;
        '';
      };
      locations."^~ /_matrix/client/unstable/org.matrix.msc4108/rendezvous" = {
        proxyPass = "http://127.0.0.1:6167";

        extraConfig = ''
          gzip off;
          proxy_cache off;
        '';
      };
      locations."^~ /_matrix/client/unstable/io.element.msc4388/rendezvous" = {
        proxyPass = "http://127.0.0.1:6167";

        extraConfig = ''
          gzip off;
          proxy_cache off;
        '';
      };
      locations."^~ /_tuwunel/" = {
        proxyPass = "http://127.0.0.1:6167";

        extraConfig = ''
          proxy_buffering off;
          proxy_read_timeout 30s;
        '';
      };
    };
    virtualHosts."livekit.matrix.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."~ ^/(sfu/get|healthz|get_token)" = {
        proxyPass = "http://127.0.0.1:8080";

        extraConfig = ''
          proxy_buffering off;
          proxy_read_timeout 30s;
        '';
      };
      locations."/" = {
        proxyPass = "http://127.0.0.1:7880";
        proxyWebsockets = true;
        extraConfig = ''
          proxy_buffering off;
          proxy_read_timeout 3600s;
          proxy_send_timeout 3600s;
        '';
      };
    };
    virtualHosts."git.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      extraConfig = ''
        merge_slashes off;
      '';

      locations."/" = {
        proxyPass = "http://127.0.0.1:3000";
        proxyWebsockets = true;

        extraConfig = ''
          client_max_body_size 512m;

          proxy_read_timeout 600s;
          proxy_send_timeout 600s;
        '';
      };
    };
    virtualHosts."cloud.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      extraConfig = ''
        client_max_body_size 0;

        add_header Strict-Transport-Security "max-age=31536000" always;
      '';
      locations."/" = {
        proxyPass = "http://127.0.0.1:9200";
        proxyWebsockets = true;

        extraConfig = ''
          proxy_buffering off;
          proxy_request_buffering off;

          proxy_read_timeout 36000s;
          proxy_send_timeout 36000s;
        '';
      };
    };
    virtualHosts."media.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."/" = {
        proxyPass = "http://127.0.0.1:8096";

        extraConfig = ''
          # Отключаем буферизацию для потокового видео
          proxy_buffering off;
          proxy_request_buffering off;

          # Разрешаем загрузку файлов и субтитров
          client_max_body_size 100m;

          # Таймауты для длительного воспроизведения
          proxy_read_timeout 3600s;
          proxy_send_timeout 3600s;
        '';
      };
      locations."/socket" = {
        proxyPass = "http://127.0.0.1:8096";
        proxyWebsockets = true;

        extraConfig = ''
          proxy_read_timeout 3600s;
          proxy_send_timeout 3600s;
        '';
      };
    };
    virtualHosts."music.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."/" = {
        proxyPass = "http://127.0.0.1:4533";

        extraConfig = ''
          proxy_buffering off;
          proxy_read_timeout 3600s;
          proxy_send_timeout 3600s;
        '';
      };
    };
    virtualHosts."photo.4uall.ru" = {
      onlySSL = true;

      sslCertificate = "/var/lib/nginx-certs/fullchain.pem";
      sslCertificateKey = "/var/lib/nginx-certs/key.pem";

      locations."/" = {
        proxyPass = "http://127.0.0.1:2283";
        proxyWebsockets = true;

        extraConfig = ''
          client_max_body_size 50000M;
          proxy_request_buffering off;
          proxy_read_timeout 600s;
          proxy_send_timeout 600s;
        '';
      };
    };
  };

  # Порт 80 не нужен.
  networking.firewall.allowedTCPPorts = [
    443
  ];
}
