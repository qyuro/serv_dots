{
  services.tailscale = {
    enable = true;
  };
  networking.firewall = {
    allowedTCPPorts = [
      22
      23145
    ];

    allowedUDPPorts = [ 23145 ];

    interfaces."tailscale0".allowedTCPPorts = [
      22
      4444
    ];
  };
}
