{
  services.i2pd = {
    enable = true;

    settings = {
      port = 23145;
      notransit = true;
      loglevel = "info";

      httpproxy = {
        enabled = true;
        address = "0.0.0.0";
        port = 4444;
      };
      http = {
        enabled = true;
        address = "127.0.0.1";
        port = 7070;
      };
    };
  };

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 4444 ];
  networking.firewall.allowedTCPPorts = [ 23145 ];
  networking.firewall.allowedUDPPorts = [ 23145 ];
}
