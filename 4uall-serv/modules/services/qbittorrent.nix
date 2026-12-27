{
  services.qbittorrent = {
    enable = true;

    openFirewall = false;

    webuiPort = 8081;

    torrentingPort = 51413;
  };
  networking.firewall = {
    allowedTCPPorts = [ 51413 ];
    allowedUDPPorts = [ 51413 ];
  };
  # networking.firewall.interfaces."tailscale0".allowedTCPPorts = [
  #   8081
  # ];
}
