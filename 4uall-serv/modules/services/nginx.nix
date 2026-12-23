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
  };

  # Порт 80 не нужен.
  networking.firewall.allowedTCPPorts = [
    443
    5222
  ];
}
