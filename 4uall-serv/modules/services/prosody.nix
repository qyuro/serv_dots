{
  services.prosody = {
    enable = true;
    dataDir = "/var/lib/prosody";

    admins = [
      "root@4uall.ru"
    ];

    httpPorts = [ 5280 ];
    httpInterfaces = [ "127.0.0.1" ];

    extraConfig = ''
      trusted_proxies = {
        "127.0.0.1";
        "::1";
      }
      turn_external_host = "4uall.ru"
      turn_external_port = 3478
      turn_external_tcp = true
      turn_external_tls_port = 5349
      turn_external_secret = "$TURN_EXTERNAL_SECRET";
    '';

    authentication = "internal_hashed";
    allowRegistration = true;
    c2sRequireEncryption = true;
    s2sSecureAuth = true;

    modules = {
      limits = true;
      websocket = true;
      mam = true;

      smacks = true;
      carbons = true;
      cloud_notify = true;
    };

    extraModules = [
      "account_activity"
      "csi_simple"
      "invites"
      "invites_adhoc"
      "invites_register"
      "smacks"
      "turn_external"
      "vcard4"
      "s2s"
    ];

    virtualHosts."4uall.ru" = {
      domain = "4uall.ru";
      enabled = true;
    };

    muc = [
      {
        domain = "conference.xmpp.4uall.ru";
        #extraConfig
      }
    ];

    httpFileShare = {
      domain = "upload.4uall.ru";

      http_host = "4uall.ru";
      http_external_url = "https://4uall.ru";

      size_limit = 100 * 1024 * 1024;
      expires_after = "7 days";
    };
  };
  networking.firewall.allowedTCPPorts = [ 5222 ];
}
