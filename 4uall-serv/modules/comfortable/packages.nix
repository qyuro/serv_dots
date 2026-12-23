{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    fastfetch
    openssl
  ];
}
