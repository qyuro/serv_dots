{ pkgs, ... }:
{
  sops = {
    age = {
      keyFile = "/var/lib/sops-nix/key.txt";
      # defaultSopsFormat = "yaml";
      # secrets = { };
      # generateKey = true;
    };
  };
  environment.systemPackages = with pkgs; [
    sops
    age
    ssh-to-age
  ];
}
