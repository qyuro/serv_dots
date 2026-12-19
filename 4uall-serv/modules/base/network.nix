{
  networking.hostName = "4uall-serv";

  networking.networkmanager.enable = true;

  networking.firewall = {
    enable = true;
    interfaces."enp4s0".allowedTCPPorts = [ 22 ];
    interfaces."tailscale0".allowedTCPPorts = [ 22 ];
  };
}
