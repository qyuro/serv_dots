{ config, ... }:
{
  services.beszel = {
    hub = {
      enable = true;

      host = "127.0.0.1";
      port = 8090;
    };
    agent = {
      enable = true;
      environmentFile = config.sops.templates."beszel-agent.env".path;

      openFirewall = false;
    };
  };

  sops.secrets.beszel-agent-key = { };

  sops.templates."beszel-agent.env".content = ''
    KEY=${config.sops.placeholder."beszel-agent-key"}
    LISTEN=127.0.0.1:45876
  '';
}
