{ pkgs, ... }:
{
  sops = {
    age = {
      keyFile = "/var/lib/sops-nix/key.txt";
    };
    # generateKey = true;
    defaultSopsFormat = "yaml";
    defaultSopsFile = ../../secrets/secrets.yaml;
    # secrets = {
    #   #After use config.sops.test-secret.path for password
    #   # test-secret = { };
    #   beget = { };
    # };
  };
  environment.systemPackages = with pkgs; [
    sops
    age
    ssh-to-age
  ];
}
