{
  services.caddy = {
    enable = true;

    email = "ur.qyuro@gmail.com";

    dataDir = "/var/lib/caddy";

    virtualHosts."4uall.ru".extraConfig = ''
      tls {
        issuer acme {
          dir https://acme-v02.api.letsencrypt.org/directory
          disable_http_challenge
        }
      }

      # XMPP WebSocket
      @xmpp_websocket path /xmpp-websocket*
      reverse_proxy @xmpp_websocket 127.0.0.1:5280

      # Prosody HTTP File Share
      @file_share path /file_share*
      reverse_proxy @file_share 127.0.0.1:5280
    '';
  };

  networking.firewall.allowedTCPPorts = [
    443
    5222
  ];
}
