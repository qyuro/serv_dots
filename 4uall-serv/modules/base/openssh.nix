{
  services.openssh = {
    enable = true;

    ports = [ 22 ];

    settings = {
      AuthenticationMethods = "publickey";
      PubkeyAuthentication = true;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "pidor" ];
      X11Forwarding = false;
    };
    openFirewall = false;
  };

  networking.firewall = {
    enable = true;
    interfaces."enp4s0".allowedTCPPorts = [ 22 ];
    interfaces."tailscale0".allowedTCPPorts = [ 22 ];
  };
}
